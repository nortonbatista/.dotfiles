# Modern CLI tooling: prompt, nicer coreutils replacements, fuzzy navigation.
# Bash integrations hook into programs.bash (enabled in ./bash.nix).
{ ... }:

{
  # Cross-shell prompt (git/status aware).
  programs.starship.enable = true;

  # `ls` replacement with colours, icons and git awareness.
  # Bash integration adds ls/ll/la/lt aliases.
  programs.eza = {
    enable = true;
    enableBashIntegration = true;
  };

  # `cat` with syntax highlighting and paging.
  programs.bat.enable = true;

  # Fuzzy finder — adds Ctrl-R (history), Ctrl-T (files), Alt-C (cd).
  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };

  # Smart directory jumping: `z <partial>` instead of long `cd` paths.
  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };

  # Faster, smarter grep.
  programs.ripgrep.enable = true;
}
