# Host: archie.
# Machine-specific settings; pulls in the generated hardware scan and the
# shared system modules.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  networking.hostName = "archie";

  # The NixOS release whose stateful defaults this system was built against.
  # Leave as-is unless you have read the upgrade docs — it is NOT the version
  # of nixpkgs you track.
  system.stateVersion = "26.05";
}
