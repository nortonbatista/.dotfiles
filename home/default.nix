# User environment for norton. Aggregates the per-topic home modules.
{ ... }:

{
  imports = [
    ./dev
    ./zsh.nix
    ./shell.nix
    ./console.nix
    ./gnome.nix
    ./librewolf.nix
    ./packages.nix
  ];

  home.username = "norton";
  home.homeDirectory = "/home/norton";

  # The Home Manager release this configuration targets. Keep in sync with
  # system.stateVersion unless you know you need otherwise.
  home.stateVersion = "26.05";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
