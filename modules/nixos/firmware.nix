# Firmware updates via fwupd. Updates are only installed on request:
#   fwupdmgr refresh && fwupdmgr get-updates && fwupdmgr update
{ ... }:

{
  services.fwupd.enable = true;
}
