# selfhost-provision

Ansible automation for provisioning an Ubuntu server for self-hosting. Idempotent server bootstrap, heading toward K3s and Terraform.

This is the idempotent replacement for the one-shot shell bootstrap I used to run — see [`vps-selfhost-template`](https://github.com/tony-nyagah/vps-selfhost-template) for the app/deploy side of the same stack.

## What it does

- Installs a baseline package set (`roles/common/defaults/main.yml`)
- Sets the hostname and pins it against cloud-init so it sticks after reboot (`roles/common/tasks/hostname.yml`)
- Updates the APT cache and installs packages idempotently (`roles/common/tasks/packages.yml`)

## Layout

```
.
├── ansible.cfg
├── inventories/
│   └── hosts.yml.example
├── playbooks/
│   ├── bootstrap.yml
│   └── facts.yml
├── roles/
│   └── common/
│       ├── defaults/main.yml
│       └── tasks/
│           ├── hostname.yml
│           ├── main.yml
│           └── packages.yml
├── Makefile
├── pyproject.toml
└── uv.lock
```

## Requirements

- Python 3.14+ and [`uv`](https://github.com/astral-sh/uv)
- A Debian/Ubuntu host you can SSH into as a sudo-capable user

The playbook uses `apt`, so it targets Debian/Ubuntu — any VPS or a homelab box.

## Usage

Copy the example inventory and point it at your host:

```bash
cp inventories/hosts.yml.example inventories/hosts.yml
# then edit ansible_host and ansible_user
```

The Makefile runs everything through `uv run --env-file .env`, so create a `.env` file first (empty is fine if you have no secrets):

```bash
touch .env
make ping        # test SSH connectivity
make facts       # show server info
make check       # preview changes (dry run)
make bootstrap   # apply the bootstrap playbook
```

Tag-scoped targets:

```bash
make hostname    # just the hostname role
make packages    # just the packages role
```

`make lint` and `make syntax` run `ansible-lint` and a playbook syntax check.

## Where this fits

This is the server-provisioning half of my self-hosting setup. The app/deploy half (rootless Podman + Caddy + GitHub Actions) lives in [`vps-selfhost-template`](https://github.com/tony-nyagah/vps-selfhost-template).
