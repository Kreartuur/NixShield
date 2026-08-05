{ config, lib, pkgs, ... }:

let
  username = config.nixshield.user.name;
in
{
  options.nixshield.user.name = lib.mkOption {
    type = lib.types.str;
    description = "Local user account managed by NixShield.";
  };

  config = {
    users.mutableUsers = true;

    users.users.${username} = {
      isNormalUser = true;
      # GDM displays this description as the visible account name.
      description = username;
      extraGroups = [ "wheel" "networkmanager" ];
      shell = pkgs.bashInteractive;
    };

    security.sudo = {
      enable = true;
      wheelNeedsPassword = true;
      execWheelOnly = true;
    };
  };
}
