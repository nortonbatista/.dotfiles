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
  boot.initrd.luks.devices."luks-607e355b-301a-4933-9277-e4ed3dacb50e".device =
    "/dev/disk/by-uuid/607e355b-301a-4933-9277-e4ed3dacb50e";

  # Let the weekly fstrim reach the SSD through the encrypted root. This
  # reveals which blocks are unused, but not their contents.
  boot.initrd.luks.devices."luks-b88f00ff-67ab-4eeb-a223-43bd480c1f6b".allowDiscards = true;
}
