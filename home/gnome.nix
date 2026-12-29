# GNOME user settings. Only the keys listed here are managed: they are reset
# to these values on every switch. Anything else can be changed in Settings.
#
# To find a key, run `dconf watch /` while changing it in the Settings app.
{ lib, ... }:

let
  inherit (lib.hm.gvariant) mkTuple;
in
{
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      # Fixed-width font used by GNOME Console and other apps. Installed by
      # modules/nixos/fonts.nix.
      monospace-font-name = "FiraCode Nerd Font Mono 11";
      enable-hot-corners = false;
    };

    # Keyboard layout: US International.
    "org/gnome/desktop/input-sources".sources = [
      (mkTuple [
        "xkb"
        "us+intl"
      ])
    ];

    # Dock favorites, in order.
    "org/gnome/shell".favorite-apps = [
      "librewolf.desktop"
      "org.gnome.TextEditor.desktop"
      "org.gnome.Nautilus.desktop"
    ];

    # Never suspend when idle. The screen still turns off and locks.
    "org/gnome/settings-daemon/plugins/power".sleep-inactive-ac-type = "nothing";

    # Show hidden files in Files and file dialogs.
    "org/gtk/gtk4/settings/file-chooser".show-hidden = true;
  };
}
