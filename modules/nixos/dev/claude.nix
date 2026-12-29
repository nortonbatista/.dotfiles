# Claude Code and the MCP server it uses to look up Nix packages and options.
{ pkgs, inputs, ... }:

{
  # Use the mcp-nixos flake's overlay so pkgs.mcp-nixos is the latest release
  # (ships its own FastMCP stack). See flake input `mcp-nixos`.
  nixpkgs.overlays = [ inputs.mcp-nixos.overlays.default ];

  environment.systemPackages = with pkgs; [
    claude-code
    mcp-nixos
  ];
}
