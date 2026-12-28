{ config, pkgs, ... }:

{
  home.username = "norton";
  home.homeDirectory = "/home/norton";

  # The Home Manager release this configuration targets. Keep in sync with
  # system.stateVersion unless you know you need otherwise.
  home.stateVersion = "26.05";

  # User-level packages, managed declaratively (separate from
  # environment.systemPackages in configuration.nix).
  home.packages = with pkgs; [
  ];

  # Git, configured declaratively. Replaces ~/.gitconfig.
  programs.git = {
    enable = true;
    settings = {
      user.name = "nortonbatista";
      user.email = "49415914+nortonbatista@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };

  # SSH client config. The private key itself lives in ~/.ssh and is NOT
  # tracked in this repo; only the client configuration is declarative.
  programs.ssh = {
    enable = true;
    # Opt out of the legacy default "Host *" block (OpenSSH's own defaults
    # already cover it); avoids the deprecation warning.
    enableDefaultConfig = false;
    settings."github.com" = {
      User = "git";
      IdentityFile = "~/.ssh/id_ed25519";
      IdentitiesOnly = true;
    };
  };

  # GitHub CLI, configured declaratively.
  programs.gh = {
    enable = true;
    # Let gh manage credentials for git over HTTPS (so `git push` works
    # once you've run `gh auth login`).
    gitCredentialHelper.enable = true;
    settings = {
      git_protocol = "https";
    };
  };

  # Bash, managed declaratively.
  programs.bash = {
    enable = true;
    shellAliases = {
      # Rebuild both the system and the user environment in one go.
      # System first (prompts for sudo), then the user env.
      rebuild = "sudo nixos-rebuild switch --flake ~/.dotfiles && home-manager switch --flake ~/.dotfiles";
    };
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
