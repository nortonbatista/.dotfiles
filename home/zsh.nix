# Zsh configuration (login shell is set in modules/nixos/shell.nix).
#
# Prompt and plugins follow Rocketseat's setup, minus oh-my-zsh and zinit:
# https://gist.github.com/diego3g/b0513d5ff6d9d983c48bed3fd8f10cdb
{ pkgs, ... }:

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

    # Plugins (zsh-completions is in home.packages below).
    autosuggestion = {
      enable = true;
      # The default color is the same as normal text in Light Owl.
      highlight = "fg=#93a1a1";
    };
    # Not fast-syntax-highlighting (which Rocketseat uses): it makes spaceship
    # print a literal $(spaceship::prompt) on commands like `source file`.
    syntaxHighlighting.enable = true;
    historySubstringSearch = {
      enable = true;
      # Terminals send either sequence for the arrows, depending on mode.
      searchUpKey = [
        "^[[A"
        "^[OA"
      ];
      searchDownKey = [
        "^[[B"
        "^[OB"
      ];
    };

    # Defaults oh-my-zsh used to provide.
    autocd = true;
    initContent = ''
      # Completion: arrow-key menu, case-insensitive matching.
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
    '';

    # Prompt.
    plugins = [
      {
        name = "spaceship-prompt";
        src = pkgs.spaceship-prompt;
        file = "lib/spaceship-prompt/spaceship.zsh";
      }
    ];
    localVariables = {
      SPACESHIP_PROMPT_ORDER = [
        "user"
        "dir"
        "host" # only shown over SSH
        "git" # branch + status
        "hg" # Mercurial branch + status
        "exec_time"
        "line_sep"
        "jobs"
        "exit_code"
        "char"
      ];
      SPACESHIP_USER_SHOW = "always";
      SPACESHIP_PROMPT_ADD_NEWLINE = "false";
      # Async mode keeps a hidden zsh running, so Console asks for confirmation
      # on every close. The prompt is just as fast without it.
      SPACESHIP_PROMPT_ASYNC = "false";
      SPACESHIP_CHAR_SYMBOL = "❯";
      SPACESHIP_CHAR_SUFFIX = " ";
    };
  };

  home.packages = [ pkgs.zsh-completions ];
}
