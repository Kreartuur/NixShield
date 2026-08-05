# Installing a NixShield role on a VMware VM

NixShield installs each role as a complete NixOS system on a dedicated VMware
VM. It does not start a nested QEMU VM.

## 1. Prepare the VM

1. Install NixOS normally in VMware.
2. Create a regular local user during the NixOS installation and log in with that account.
3. Copy or clone this repository into the VM.
4. Create a VMware snapshot before the first activation.

Each VMware clone has its own disk UUID. Run the preparation script separately
inside every clone.

## 2. Select a role

Supported role names are:

```text
workstation
admin
pentest
soc
```

The examples below use `soc`. Replace it with the desired role.

## 3. Generate the host-specific files

From the repository root:

```bash
bash scripts/prepare-host.sh soc
```

Run it as the regular local user, without `sudo`.

This script:

- copies `/etc/nixos/hardware-configuration.nix` to `hosts/soc/`;
- detects UEFI or legacy BIOS;
- generates `hosts/soc/boot-local.nix`;
- detects the current regular username and generates `hosts/soc/user-local.nix`;
- reminds you to verify `system.stateVersion`.

Review the generated files:

```bash
sed -n '1,220p' hosts/soc/hardware-configuration.nix
cat hosts/soc/boot-local.nix
cat hosts/soc/user-local.nix
grep -R "system.stateVersion" /etc/nixos modules/common/base.nix
```

## 4. Build without activation

```bash
bash scripts/build-host.sh soc
```

A successful build creates a system derivation but does not change the running
system.

## 5. Test temporarily

```bash
bash scripts/test-host.sh soc
```

The test activation lasts until the next reboot. Verify at least:

```bash
hostnamectl
getent passwd "$(id -un)"
systemctl --failed
ip address
sudo ss -tulpen
```

A reboot returns to the previous persistent generation if the temporary test is
not satisfactory.

## 6. Make the role persistent

```bash
bash scripts/switch-host.sh soc
sudo reboot
```

After reboot:

```bash
hostnamectl
sudo nixos-rebuild list-generations
```

## 7. Roll back

Select an older generation under **All Configurations** in the systemd-boot
menu, or run:

```bash
sudo nixos-rebuild switch --rollback
sudo reboot
```

## Script summary

| Script | Purpose |
|---|---|
| `bash scripts/prepare-host.sh <role>` | Copies hardware data and generates boot and user settings |
| `bash scripts/build-host.sh <role>` | Builds without activating |
| `bash scripts/test-host.sh <role>` | Activates temporarily until reboot |
| `bash scripts/switch-host.sh <role>` | Activates persistently and adds a boot generation |
