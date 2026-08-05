{ pkgs, ... }:
{
  # Network and service discovery tooling for authorized assessments.
  environment.systemPackages = with pkgs; [
    dnsutils
    enum4linux-ng
    netcat-gnu
    nmap
  ];
}
