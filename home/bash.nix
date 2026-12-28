# Bash shell configuration.
{ ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      # Rebuild both the system and the user environment in one go.
      # System first (prompts for sudo), then the user env.
      rebuild = "sudo nixos-rebuild switch --flake ~/.dotfiles && home-manager switch --flake ~/.dotfiles";
    };
  };
}
