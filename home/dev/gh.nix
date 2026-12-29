# GitHub CLI. Note: Home Manager renders ~/.config/gh/config.yml read-only,
# so `gh auth login` / `gh config set` print a harmless write warning; auth
# still persists to the system keyring.
{ ... }:

{
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
    settings = {
      git_protocol = "ssh";
    };
  };
}
