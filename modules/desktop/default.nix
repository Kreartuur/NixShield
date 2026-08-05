{ pkgs, ... }:
{
  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.xserver.xkb = {
    layout = "be";
    variant = "";
  };

  environment.systemPackages = with pkgs; [
    firefox
    gnome-terminal
    keepassxc
  ];
}
