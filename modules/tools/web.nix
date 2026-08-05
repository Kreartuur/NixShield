{ pkgs, ... }:
{
  # Web application assessment tooling.
  environment.systemPackages = with pkgs; [
    burpsuite
    ffuf
    gobuster
    sqlmap
  ];
}
