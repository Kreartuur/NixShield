#!/usr/bin/env bash
set -euo pipefail
[[ $# -eq 1 ]] || { echo "Usage: $0 workstation|admin|pentest|soc" >&2; exit 1; }
profile="$1"
case "$profile" in workstation|admin|pentest|soc) ;; *) exit 1 ;; esac
sudo nixos-rebuild build --flake ".#nixshield-$profile" --show-trace
