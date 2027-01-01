# User-level packages, installed into the Home Manager profile (separate from
# the system-wide environment.systemPackages).
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    obsidian # Markdown notes
  ];
}
