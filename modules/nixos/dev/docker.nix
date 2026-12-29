# Docker, running rootless as a user service (`systemctl --user status docker`).
#
# Rootless because membership in the usual `docker` group is equivalent to
# passwordless root, and rootful Docker's published ports bypass the firewall.
{ lib, ... }:

{
  virtualisation.docker.rootless = {
    enable = true;
    # Set DOCKER_HOST so docker and compose find the user daemon.
    setSocketVariable = true;
  };

  # The unit is enabled for every user, including the GDM login screen, where
  # it fails to start.
  systemd.user.services.docker.unitConfig.ConditionUser = lib.mkForce "norton";
}
