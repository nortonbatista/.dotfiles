# System-wide developer tooling.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    claude-code
    mcp-nixos
  ];
}
