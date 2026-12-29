# Aggregates every system module in this directory. Hosts import this folder.
{ ... }:

{
  imports = [
    ./boot.nix
    ./networking.nix
    ./locale.nix
    ./desktop.nix
    ./audio.nix
    ./firmware.nix
    ./fonts.nix
    ./shell.nix
    ./users.nix
    ./nix-settings.nix
    ./packages.nix
    ./dev.nix
    ./docker.nix
  ];
}
