# Nix daemon settings and global nixpkgs configuration.
{ ... }:

{
  # Enable flakes and the unified `nix` CLI.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Allow unfree packages system-wide.
  nixpkgs.config.allowUnfree = true;

  # Weekly garbage collection: drop generations/paths older than 14 days so
  # the store doesn't balloon on nixos-unstable's frequent rebuilds.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Weekly store optimisation: hard-link identical files to reclaim disk.
  # Scheduled (not auto-optimise-store) to avoid per-build overhead.
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
}
