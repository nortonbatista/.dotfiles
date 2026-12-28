# Graphical desktop: X11, GNOME, the GDM login manager, keyboard layout,
# and the Firefox browser.
{ ... }:

{
  services.xserver.enable = true;

  # GNOME + GDM. (These moved out of services.xserver.* in recent NixOS.)
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # X11 keyboard layout (console/TTY keymap lives in locale.nix).
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };

  programs.firefox.enable = true;
}
