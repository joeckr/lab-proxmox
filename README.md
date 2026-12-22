# lab-proxmox

OpenTofu modules and documentation for bootstrapping a Proxmox VE node or datacenter from a fresh installation.

---

## Getting Started

1. Complete the one-time Day-0 setup in the [Prerequisites & Day-0 Setup Guide](docs/prerequisites.md) (install Proxmox VE, create your cluster, and provision an API token).
2. Configure your cluster variables:

   ```bash
   cp stacks/bootstrap/terraform.tfvars.example stacks/bootstrap/terraform.tfvars
   ```

3. Initialize, review, and apply:

   ```bash
   mise run tofu-init
   mise run tofu-plan
   mise run tofu-apply
   ```

---

## Directory Structure

```text
.
├── docs/
│   ├── README.md                  # Documentation index
│   └── prerequisites.md           # Day-0 Proxmox VE install & API token setup
├── modules/
│   ├── apt-repositories/          # Configure no-subscription & disable enterprise APT repos
│   ├── iam/                       # Resource pools, scoped roles, users, API tokens, and ACLs
│   ├── images/                    # Download ISOs, LXC templates, and VM disk images
│   ├── storage-nfs/               # Attach shared NFS exports (e.g. TrueNAS)
│   ├── storage-pbs/               # Connect Proxmox Backup Server datastores & backup jobs
│   └── storage-zfs/               # Register ZFS storage pools & multi-node ZFS replication
└── stacks/
    └── bootstrap/                 # Root stack composing bootstrap modules for your cluster
```

---

## Documentation

Extended guides live under [`docs/`](docs/README.md):

- [Prerequisites & Day-0 Setup](docs/prerequisites.md) — Installing Proxmox VE, initial datacenter/node setup, and creating an OpenTofu API token.
- [`modules/apt-repositories`](modules/apt-repositories/README.md) — Open-source (`no-subscription`) APT repository configuration across one or more nodes.
- [`modules/iam`](modules/iam/README.md) — Resource pools, custom least-privilege roles, users, API tokens, and ACLs.
- [`modules/images`](modules/images/README.md) — Automated downloads of OS ISOs, LXC templates, and VM disk images.
- [`modules/storage-nfs`](modules/storage-nfs/README.md) — Shared NFS storage (TrueNAS) for ISOs, LXC templates, snippets, or VM disks.
- [`modules/storage-pbs`](modules/storage-pbs/README.md) — Proxmox Backup Server datastores and scheduled cluster backup jobs.
- [`modules/storage-zfs`](modules/storage-zfs/README.md) — Local ZFS pools and multi-node ZFS replication jobs for HA.
- [`stacks/bootstrap`](stacks/bootstrap/README.md) — Root bootstrap stack usage and variables.

---

## Tooling & Tasks

This repository uses [`mise`](https://mise.jdx.dev/) for tool version management and [`hk`](https://hk.jdx.dev/) for git hooks and linting.

```bash
# Install tools and git hooks
mise run install
```

| Task | Description | Command |
|---|---|---|
| `install` | Install tools, set up git hooks, and apply GitHub repo settings | `hk install --mise` |
| `hk` (or `check`) | Run all linters and hook checks | `hk check --all` |
| `tofu-init [dir]` | Initialize OpenTofu (default: `stacks/bootstrap`) | `tofu -chdir=<dir> init` |
| `tofu-fmt` | Format all OpenTofu files in the repository | `tofu fmt -recursive .` |
| `tofu-validate [dir]` | Validate OpenTofu config (target or all modules/stacks) | `tofu -chdir=<dir> validate` |
| `tofu-plan [dir]` | Plan OpenTofu changes (default: `stacks/bootstrap`) | `tofu -chdir=<dir> plan` |
| `tofu-apply [dir]` | Apply OpenTofu config (default: `stacks/bootstrap`) | `tofu -chdir=<dir> apply` |
| `tofu-destroy [dir]` | Destroy OpenTofu resources (default: `stacks/bootstrap`) | `tofu -chdir=<dir> destroy` |
| `tofu-docs [dir]` | Regenerate OpenTofu README docs (target or all modules/stacks) | `terraform-docs markdown table ...` |
| `trivy-config` | Scan repository for IaC misconfigurations | `trivy config --severity CRITICAL,HIGH --exit-code 1 .` |
| `trivy-fs` | Scan repository filesystem for security vulnerabilities | `trivy fs .` |

---

## Conventional Commits & Releases

Commits follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

- `feat:` — Triggers a **minor** release.
- `fix:` — Triggers a **patch** release.
- `feat!:` — Triggers a **major** release.
- `chore:`, `docs:`, `ci:`, `test:`, `refactor:` — Maintenance changes (no release bump).

## License

Please refer to the [`LICENSE`](LICENSE) file for details.
