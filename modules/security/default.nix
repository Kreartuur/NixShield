{ ... }:
{
  imports = [
    ./apparmor.nix
    ./audit.nix
    ./firewall.nix
    ./hardening.nix
    ./ssh.nix
  ];
}
