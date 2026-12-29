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
}
