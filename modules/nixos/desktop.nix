# Graphical desktop: X11, GNOME, the GDM login manager, and keyboard layout.
# The web browser (LibreWolf) is managed per-user in home/librewolf.nix.
{ pkgs, ... }:

{
  services.xserver.enable = true;

  # GNOME + GDM. (These moved out of services.xserver.* in recent NixOS.)
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Log norton in automatically, skipping the GDM login screen.
  services.displayManager.autoLogin = {
    enable = true;
    user = "norton";
  };

  # X11 keyboard layout (console/TTY keymap lives in locale.nix).
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };

  # Strip GNOME's default apps we don't use. Essentials (Files, Console,
  # Settings, Calculator, Text Editor, System Monitor, image/document
  # viewers, Disks) are kept.
  environment.gnome.excludePackages = with pkgs; [
    epiphany          # GNOME Web (using Firefox instead)
    gnome-tour        # welcome tour
    gnome-maps
    gnome-weather
    gnome-music
    gnome-contacts
    gnome-connections # remote desktop client
    gnome-characters
    gnome-tecla       # keyboard layout viewer
    gnome-clocks
    gnome-calendar
    gnome-logs
    gnome-font-viewer
    yelp              # help viewer
    snapshot          # camera
    simple-scan       # document scanner
    showtime          # video player
    decibels          # audio player
    gnome-user-docs
  ];

  # Drop the offline HTML docs — this removes the "NixOS Manual" app from
  # GNOME (the nixos-help launcher) and the HTML manual. Man pages are
  # unaffected, so `man configuration.nix` still works.
  documentation.doc.enable = false;
}
