# Zsh configuration (login shell is set in modules/nixos/shell.nix).
{ ... }:

{
  programs.zsh = {
    enable = true;
    shellAliases = {
      # Rebuild both the system and the user environment in one go.
      # System first (prompts for sudo), then the user env.
      rebuild = "sudo nixos-rebuild switch --flake ~/.dotfiles && home-manager switch --flake ~/.dotfiles";

      # Bump flake inputs to their latest revisions, then rebuild. Does NOT
      # commit flake.lock — review/test first, then commit it yourself.
      rebuild-update = "nix flake update --flake ~/.dotfiles && sudo nixos-rebuild switch --flake ~/.dotfiles && home-manager switch --flake ~/.dotfiles";
    };
  };
}
