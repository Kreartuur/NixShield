{ pkgs, ... }:
{
  # Windows and Active Directory assessment tooling.
  environment.systemPackages = with pkgs; [
    netexec
    python314Packages.impacket
  ];
}
