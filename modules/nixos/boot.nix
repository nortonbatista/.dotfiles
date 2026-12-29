# Bootloader and encrypted-device unlocking.
{ ... }:

{
  # systemd-boot on EFI.
  boot.loader.systemd-boot.enable = true;
  # Keep /boot (1 GB) from filling up with old kernels.
  boot.loader.systemd-boot.configurationLimit = 10;
  # Don't allow editing kernel parameters from the boot menu, which would
  # give root access without a password.
  boot.loader.systemd-boot.editor = false;
  boot.loader.efi.canTouchEfiVariables = true;

  # Unlock the encrypted swap device at boot.
  # (The encrypted root is declared in hardware-configuration.nix.)
  boot.initrd.luks.devices."luks-f80b5169-46a5-441b-aa63-31ab3a125350".device =
    "/dev/disk/by-uuid/f80b5169-46a5-441b-aa63-31ab3a125350";
}
