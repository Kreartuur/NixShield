{ pkgs, ... }:
{
  # Shared Python runtime for roles that need scripting or Python-based tools.
  # Python packages should preferably be declared through Nix rather than
  # installed globally with pip, preserving reproducibility.
  environment.systemPackages = with pkgs; [
    python314
  ];
}
