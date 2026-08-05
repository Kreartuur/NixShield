{ pkgs, ... }:
{
  # Password auditing and recovery tooling for authorized engagements.
  environment.systemPackages = with pkgs; [
    hashcat
    hydra
    john
    wordlists
  ];
}
