{ pkgs, ... }:
{
  # SOC, DFIR and network-analysis toolkit.
  environment.systemPackages = with pkgs; [
    binwalk
    bulk_extractor
    exiftool
    sleuthkit
    suricata
    tcpdump
    volatility3
    yara
    zeek
  ];
}
