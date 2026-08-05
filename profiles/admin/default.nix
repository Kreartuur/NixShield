{ ... }:
{
  imports = [
    ../../modules/common
    ../../modules/desktop
    ../../modules/security
    ../../modules/observability
    ../../modules/tools/administration.nix
  ];

  networking.hostName = "nixshield-admin";
  boot.kernel.sysctl."kernel.unprivileged_userns_clone" = 0;
}
