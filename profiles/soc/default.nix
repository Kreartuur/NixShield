{ config, pkgs, lib, ... }:

{
  imports = [
    ../../modules/common
    ../../modules/desktop
    ../../modules/security
    ../../modules/observability
    ../../modules/tools/forensics.nix
  ];

  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "volatility3"
    ];

  networking.hostName = "nixshield-soc";

  users.users.${config.nixshield.user.name}.extraGroups = [ "wireshark" ];
  programs.wireshark.enable = true;

  environment.systemPackages = with pkgs; [
    wireshark
  ];
}