# GNOME user settings.
{ ... }:

{
  dconf.settings = {
    # Fixed-width font used by GNOME Console and other apps. Installed by
    # modules/nixos/fonts.nix.
    "org/gnome/desktop/interface".monospace-font-name = "FiraCode Nerd Font Mono 11";

    # Custom shortcuts. GNOME only loads the entries listed here, so add new
    # ones to this list too. It replaces any made in the Settings app.
    "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [
      "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/console/"
    ];
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/console" = {
      name = "Open Console";
      command = "kgx";
      binding = "<Control><Alt>t";
    };
  };
}
