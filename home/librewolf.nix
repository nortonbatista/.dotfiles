# LibreWolf — a privacy-focused Firefox fork.
#
# Configured through policies, which add to LibreWolf's own (uBlock Origin
# comes from those) and apply to the existing profile. `about:policies` shows
# the active ones.
{ ... }:

{
  programs.librewolf = {
    enable = true;
    policies = {
      # Reopen the previous windows and tabs.
      Homepage.StartPage = "previous-session";

      # Sites that stay logged in; other cookies are cleared on exit.
      Cookies.Allow = [ "https://github.com" ];

      # Proton Pass, pinned to the toolbar and allowed in private windows.
      ExtensionSettings."78272b6fa58f4a1abaac99321d503a20@proton.me" = {
        installation_mode = "normal_installed";
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/proton-pass/latest.xpi";
        default_area = "navbar";
        private_browsing = true;
      };
    };
  };
}
