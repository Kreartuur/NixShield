{ lib, ... }:

{
  imports = [
    ../../modules/common
    ../../modules/desktop
    ../../modules/security
    ../../modules/observability
    ../../modules/tools/productivity.nix
  ];

  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "vscode"
    ];

  networking.hostName = "nixshield-workstation";
}
