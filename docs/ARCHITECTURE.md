# Architecture

```text
Host-specific storage, boot and user
             │
             ▼
      hosts/<role>
             │
             ├── VMware integration
             └── profiles/<role>
                     │
                     ├── common system
                     ├── GNOME desktop
                     ├── security baseline
                     ├── observability
                     └── role packages
```

Profiles are complete systems because each flake configuration includes both a host and a role. Shared controls remain centralized under `modules/`.

## Tool collection layer

Role profiles do not need to carry long package lists. They compose reusable
modules from `modules/tools/`:

```text
profiles/pentest
├── modules/tools/python.nix
├── modules/tools/recon.nix
├── modules/tools/web.nix
├── modules/tools/windows.nix
├── modules/tools/passwords.nix
├── modules/tools/exploitation.nix
└── modules/tools/connectivity.nix
```

The SOC, Admin and Workstation profiles follow the same model with their own
collections. This keeps profiles readable while retaining declarative package
management.

## Local user selection

The repository does not hard-code a personal username. During preparation,
`bash scripts/prepare-host.sh <role>` detects the regular user running the
script and generates `hosts/<role>/user-local.nix`. That file is ignored by Git
and supplies `nixshield.user.name` to the shared user module and role-specific
group assignments.
