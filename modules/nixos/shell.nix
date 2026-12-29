# System shells. Per-user zsh config lives in home/zsh.nix.
{ pkgs, ... }:

{
  # Interactive login shell. The system module is required so zsh gets the
  # NixOS environment and is listed in /etc/shells.
  programs.zsh = {
    enable = true;
    # Home Manager's .zshrc already runs compinit; don't do it twice.
    enableGlobalCompInit = false;
  };
  users.users.norton.shell = pkgs.zsh;

  # /bin/sh, used by `#!/bin/sh` scripts and system(3). Dash is strictly
  # POSIX: scripts relying on bashisms must use `#!/usr/bin/env bash`.
  environment.binsh = "${pkgs.dash}/bin/dash";
}
