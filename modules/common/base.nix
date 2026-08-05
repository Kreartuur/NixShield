{ pkgs, ... }:
{
  time.timeZone = "Europe/Brussels";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "be-latin1";

  networking.networkmanager.enable = true;
  services.fstrim.enable = true;


  environment.systemPackages = with pkgs; [
    curl
    file
    git
    jq
    openssl
    ripgrep
    tmux
    tree
    unzip
    vim
    wget
    zip
    net-tools
  ];

  # Keep the version from the original installation. Do not raise this merely
  # because Nixpkgs was updated.
  system.stateVersion = "26.05";
}
