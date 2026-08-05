{ pkgs, ... }:
{
  # Infrastructure and network administration toolkit.
  environment.systemPackages = with pkgs; [
    ansible
    dnsutils
    inetutils
    iperf3
    mtr
    openssh
    rsync
    tcpdump
    traceroute
    wireguard-tools
  ];
}
