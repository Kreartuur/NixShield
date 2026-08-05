# Deployment workflow

## One VM per system

The preferred model is four VMware clones. Run `bash scripts/prepare-host.sh` inside every clone so its disk UUID is captured locally.

## Safe activation sequence

1. Create a VMware snapshot.
2. Run `bash scripts/prepare-host.sh`.
3. Verify `system.stateVersion`.
4. Run `nixos-rebuild build`.
5. Run `nixos-rebuild test`.
6. Verify networking, desktop and services.
7. Run `nixos-rebuild switch`.
8. Reboot and perform acceptance tests.

## Why generated hardware files are ignored

Disk UUIDs, filesystems and boot devices belong to a specific machine. Publishing them would make the repository less portable and could encourage users to apply an invalid storage configuration.
