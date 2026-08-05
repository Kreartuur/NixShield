{ lib, config, ... }:
{
  options.nixshield.ssh.enable = lib.mkEnableOption "the hardened OpenSSH server";

  config = lib.mkIf config.nixshield.ssh.enable {
    services.openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        X11Forwarding = false;
        AllowAgentForwarding = false;
        AllowTcpForwarding = "no";
        MaxAuthTries = 3;
      };
    };
  };
}
