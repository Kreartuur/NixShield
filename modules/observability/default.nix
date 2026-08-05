{ pkgs, ... }:
{
  services.journald.extraConfig = ''
    Storage=persistent
    Compress=yes
    SystemMaxUse=1G
    RuntimeMaxUse=256M
    MaxRetentionSec=1month
  '';

  environment.systemPackages = with pkgs; [
    audit
    lsof
    strace
    sysstat
  ];
}
