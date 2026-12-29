# User accounts. Set the password once with `passwd` after first boot.
{ pkgs, ... }:

{
  users.users.norton = {
    isNormalUser = true;
    description = "Norton";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      # Packages scoped to this system user. Prefer home/ (Home Manager)
      # for user tooling; keep this for packages that must be tied to the
      # system user account itself.
    ];
  };
}
