# Prerequisites & Day-0 Setup

Before OpenTofu can manage your Proxmox VE node or datacenter via the [`bpg/proxmox`](https://registry.terraform.io/providers/bpg/proxmox/latest/docs) provider, you need to complete a few one-time manual steps on the hypervisor:

1. Install Proxmox VE on your hardware.
2. Perform minimal datacenter / node setup (and optionally form a cluster).
3. Create a dedicated OpenTofu user and API token.
4. Verify API access from your workstation.

---

## 1. Install Proxmox VE

1. **Download the ISO**: Grab the latest Proxmox VE ISO from [proxmox.com/en/downloads](https://www.proxmox.com/en/downloads) and verify its SHA-256 checksum.
2. **Create bootable media**: Flash the ISO to a USB drive (e.g., `dd`, Balena Etcher, Rufus in DD mode, or Ventoy).
3. **Run the installer**:
   - **Target disk**: Choose your boot drive and filesystem (`ext4`/LVM for a single disk, or ZFS RAID1/RAIDZ if using multiple enterprise/reliable drives).
   - **Location & Timezone**: Set your country, timezone, and keyboard layout.
   - **Administrator credentials**: Set a strong `root` password and an admin email address.
   - **Management network**:
     - Select the management NIC.
     - Set a descriptive FQDN hostname (e.g., `pve01.lab.internal`).
     - Assign a **static IP address** (with CIDR, e.g., `192.168.1.10/24`), gateway, and DNS server.
4. **Reboot & verify**: Remove the USB drive, reboot, and confirm the Web UI is reachable at `https://<node-ip>:8006`.

---

## 2. Initial Datacenter & Node Setup

### Single Node vs. Cluster

- **Single node**: Proxmox VE automatically creates a Datacenter scope around your standalone node. No extra cluster setup is needed.
- **Multi-node cluster**:
  1. On the first node, open **Datacenter → Cluster → Create Cluster** and give the cluster a name (e.g., `lab`).
  2. Click **Join Information → Copy Information**.
  3. On each additional freshly installed node, open **Datacenter → Cluster → Join Cluster**, paste the join information, enter the first node's `root` password, and select the cluster network link.

### Package Repositories (Homelab / No-Subscription)

If you do not have a paid Proxmox subscription, switch to the no-subscription repository so the node can receive updates:

- **Web UI**: Select your node → **Updates → Repositories**:
  - Disable `pve-enterprise` (and `ceph` enterprise if present).
  - Add **No-Subscription** (`pve-no-subscription`).
- **CLI** (optional update check via SSH as `root`):

```bash
apt update && apt full-upgrade -y
```

### SSH Access (Optional but Recommended)

Most Proxmox resources are managed purely over the HTTPS API, but some `bpg/proxmox` operations (such as uploading certain files or snippets) can optionally use SSH. Adding your workstation's SSH public key to `root` (or a dedicated SSH user) is useful for both recovery and optional provider features:

```bash
ssh-copy-id root@<node-ip>
```

---

## 3. Create an OpenTofu User & API Token

Using a dedicated API token instead of `root@pam` password credentials is safer, easier to rotate, and works cleanly with OpenTofu and GitOps tooling.

> **Bootstrap Permissions Note**: Because these modules bootstrap datacenter- and node-level resources (users, roles, storage, networking, firewall, etc.), the bootstrap token needs `Administrator` permissions on `/`. Once your datacenter is bootstrapped, you can use OpenTofu itself to create narrower, least-privilege roles and tokens for day-2 workload deployments.

### Option A: Using the CLI (`pveum`) — Recommended

SSH into a Proxmox node as `root` and run:

```bash
# 1. Create a dedicated OpenTofu user in the Proxmox VE realm
pveum user add opentofu@pve --comment "OpenTofu automation user"

# 2. Grant Administrator permissions on the datacenter root (/)
pveum aclmod / -user opentofu@pve -role Administrator

# 3. Create an API token (privsep=0 inherits the user's ACLs)
pveum user token add opentofu@pve bootstrap --privsep 0
```

> **Copy the token secret immediately** — Proxmox only displays the `value` (UUID secret) once when the token is created.

If you prefer **Privilege Separation (`--privsep 1`)**, also grant the token its own ACL:

```bash
pveum user token add opentofu@pve bootstrap --privsep 1
pveum aclmod / -token 'opentofu@pve!bootstrap' -role Administrator
```

### Option B: Using the Proxmox Web UI

1. **Create the user**:
   - Go to **Datacenter → Permissions → Users → Add**.
   - **User name**: `opentofu`
   - **Realm**: `Proxmox VE authentication server` (`pve`)
   - **Comment**: `OpenTofu automation user`
   - Click **Add**.
2. **Assign permissions**:
   - Go to **Datacenter → Permissions → Add → User Permission**.
   - **Path**: `/`
   - **User**: `opentofu@pve`
   - **Role**: `Administrator`
   - **Propagate**: Checked
   - Click **Add**.
3. **Create the API token**:
   - Go to **Datacenter → Permissions → API Tokens → Add**.
   - **User**: `opentofu@pve`
   - **Token ID**: `bootstrap`
   - **Privilege Separation**: Unchecked (or if checked, add a **API Token Permission** for `opentofu@pve!bootstrap` on `/` with role `Administrator`).
   - Click **Add** and copy the **Token ID** and **Secret** immediately.

---

## 4. Verify API Access & Configure Your Local Environment

### Quick API Connectivity Check

Replace `<node-ip>` and `<token-secret>` with your values and verify you get a JSON response containing your Proxmox VE version:

```bash
curl -k \
  -H "Authorization: PVEAPIToken=opentofu@pve!bootstrap=<token-secret>" \
  "https://<node-ip>:8006/api2/json/version"
```

Expected response shape:

```json
{"data":{"release":"8.4","repoid":"...","version":"8.4.1"}}
```

> If you receive `401 Unauthorized`, double-check the token format (`user@realm!token-id=secret`). If you receive `403 Permission check failed`, verify the ACL on `/` (and check whether Privilege Separation is enabled on the token).

### Export Environment Variables for OpenTofu

The `bpg/proxmox` provider natively reads these environment variables:

```bash
export PROXMOX_VE_ENDPOINT="https://<node-ip>:8006/"
export PROXMOX_VE_API_TOKEN="opentofu@pve!bootstrap=<token-secret>"
export PROXMOX_VE_INSECURE="true"  # Set to false once valid TLS certs are configured
```

If you use `mise`, you can place these in `~/.mise/.env` (outside the repository) — `mise.toml` automatically loads `~/.mise/.env` with redaction enabled so secrets never get committed to git.
