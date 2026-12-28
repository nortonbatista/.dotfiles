# Packages installed into the system profile (available to every user).
# User-only tooling belongs in home/ instead.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    claude-code
    mcp-nixos
    git
  ];
}
