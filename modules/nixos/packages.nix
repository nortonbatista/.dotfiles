# Packages installed into the system profile (available to every user).
# User-only tooling belongs in home/; developer tooling in dev.nix.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # git must stay system-wide: nixos-rebuild reads the flake's git tree.
    git
  ];
}
