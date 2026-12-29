# Modern CLI tooling: nicer coreutils replacements, fuzzy navigation.
# Zsh integrations hook into programs.zsh (enabled in ./zsh.nix).
{ ... }:

{
  # `ls` replacement with colours, icons and git awareness.
  # Zsh integration adds ls/ll/la/lt aliases.
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
    git = true;
  };

  # `cat` with syntax highlighting and paging.
  programs.bat = {
    enable = true;
    config.theme = "ansi"; # use the terminal's colors
  };

  # Fuzzy finder — adds Ctrl-R (history), Ctrl-T (files), Alt-C (cd).
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [ "--color=light" ];
  };

  # Smart directory jumping: `z <partial>` instead of long `cd` paths.
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # Faster, smarter grep.
  programs.ripgrep.enable = true;
}
