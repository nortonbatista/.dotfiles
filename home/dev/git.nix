# Git identity and defaults (replaces ~/.gitconfig).
{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "nortonbatista";
      user.email = "49415914+nortonbatista@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };
}
