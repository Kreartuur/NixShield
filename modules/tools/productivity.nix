{ pkgs, ... }:
{
  # Daily productivity applications for the workstation role.
  environment.systemPackages = with pkgs; [
    libreoffice-fresh
    thunderbird
    vscode
  ];
}
