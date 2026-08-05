{ pkgs, ... }:
{
  # VPN client used to reach isolated training and assessment networks.
  environment.systemPackages = with pkgs; [
    openvpn
  ];
}
