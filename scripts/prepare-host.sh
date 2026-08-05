#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 workstation|admin|pentest|soc" >&2
  exit 1
}

[[ $# -eq 1 ]] || usage
profile="$1"
case "$profile" in
  workstation|admin|pentest|soc) ;;
  *) usage ;;
esac

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
host_dir="$repo_root/hosts/$profile"
source_hw="/etc/nixos/hardware-configuration.nix"

if [[ ! -r "$source_hw" ]]; then
  echo "Cannot read $source_hw" >&2
  exit 1
fi

cp "$source_hw" "$host_dir/hardware-configuration.nix"

current_user="$(id -un)"
if [[ "$current_user" == "root" ]]; then
  echo "Run this script as the regular local user, not as root." >&2
  exit 1
fi
if [[ ! "$current_user" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
  echo "Unsupported local username: $current_user" >&2
  exit 1
fi

cat > "$host_dir/user-local.nix" <<NIX
{ ... }:

{
  nixshield.user.name = "$current_user";
}
NIX

if [[ -d /sys/firmware/efi ]]; then
  cat > "$host_dir/boot-local.nix" <<'NIX'
{ ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
NIX
  boot_mode="UEFI/systemd-boot"
else
  root_source="$(findmnt -n -o SOURCE /)"
  parent_disk="$(lsblk -no PKNAME "$root_source" 2>/dev/null | head -n1 || true)"
  if [[ -z "$parent_disk" ]]; then
    echo "BIOS detected, but the boot disk could not be determined." >&2
    echo "Create hosts/$profile/boot-local.nix manually." >&2
    exit 1
  fi
  cat > "$host_dir/boot-local.nix" <<NIX
{ ... }:
{
  boot.loader.grub = {
    enable = true;
    device = "/dev/$parent_disk";
  };
}
NIX
  boot_mode="BIOS/GRUB on /dev/$parent_disk"
fi

current_state_version="$(grep -RhoE 'system\.stateVersion[[:space:]]*=[[:space:]]*"[0-9]+\.[0-9]+"' /etc/nixos 2>/dev/null | head -n1 | grep -oE '[0-9]+\.[0-9]+' || true)"

printf '\nPrepared %s for profile %s\n' "$host_dir" "$profile"
printf 'Local user: %s\n' "$current_user"
printf 'Boot mode: %s\n' "$boot_mode"
if [[ -n "$current_state_version" ]]; then
  printf 'Current system.stateVersion appears to be %s. Verify modules/common/base.nix before switching.\n' "$current_state_version"
fi
printf '\nNext commands:\n'
printf '  nix flake check --no-build\n'
printf '  bash scripts/build-host.sh %s\n' "$profile"
printf '  bash scripts/test-host.sh %s\n' "$profile"
printf '  bash scripts/switch-host.sh %s\n' "$profile"
