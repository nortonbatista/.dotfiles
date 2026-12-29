# Git identity and defaults (replaces ~/.gitconfig).
{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "nortonbatista";
      user.email = "49415914+nortonbatista@users.noreply.github.com";
      init.defaultBranch = "main";

      push.autoSetupRemote = true; # first push of a branch needs no -u
      pull.rebase = true; # no merge commits from pulling
      rebase.autoStash = true; # rebase with uncommitted changes
      fetch.prune = true; # forget branches deleted on the remote

      diff.algorithm = "histogram"; # more readable diffs
      merge.conflictStyle = "zdiff3"; # show the original text in conflicts
      commit.verbose = true; # show the diff while writing the message
      branch.sort = "-committerdate"; # most recent branches first
    };
  };

  # Syntax-highlighted diffs.
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      light = true;
      syntax-theme = "ansi"; # use the terminal's colors
      minus-style = "syntax #ffebe9";
      minus-emph-style = "syntax #ffcecb";
      plus-style = "syntax #e6ffec";
      plus-emph-style = "syntax #abf2bc";
      line-numbers = true;
      line-numbers-zero-style = "#93a1a1"; # default is unreadable on light
      navigate = true; # n/N jump between files
    };
  };
}
