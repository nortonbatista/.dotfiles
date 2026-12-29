# Networking. The hostname itself is set per-host in hosts/<name>/default.nix.
{ ... }:

{
  networking.networkmanager.enable = true;

  # Network discovery (mDNS), which GNOME turns on. Not needed without network
  # printers or casting, and it was the only port open in the firewall.
  services.avahi.enable = false;
}
