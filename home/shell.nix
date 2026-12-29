# Modern CLI tooling: prompt, nicer coreutils replacements, fuzzy navigation.
# Zsh integrations hook into programs.zsh (enabled in ./zsh.nix).
{ ... }:

{
  # Cross-shell prompt (git/status aware).
  programs.starship.enable = true;

  # `ls` replacement with colours, icons and git awareness.
  # Zsh integration adds ls/ll/la/lt aliases.
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
    git = true;
  };

  # `cat` with syntax highlighting and paging.
  programs.bat.enable = true;

  # Fuzzy finder — adds Ctrl-R (history), Ctrl-T (files), Alt-C (cd).
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  # Smart directory jumping: `z <partial>` instead of long `cd` paths.
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # Faster, smarter grep.
  programs.ripgrep.enable = true;
}
