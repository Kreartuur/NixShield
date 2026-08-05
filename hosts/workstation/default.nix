{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./boot-local.nix
    ./user-local.nix
    ../../modules/platforms/vmware.nix
  ];
}
