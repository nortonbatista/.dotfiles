# GNOME user settings.
{ ... }:

{
  # Fixed-width font used by GNOME Console and other apps. Installed by
  # modules/nixos/fonts.nix.
  dconf.settings."org/gnome/desktop/interface".monospace-font-name = "FiraCode Nerd Font Mono 11";
}
