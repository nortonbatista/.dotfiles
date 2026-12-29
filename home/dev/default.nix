# Developer tooling (user-level). Aggregates the per-tool modules.
{ ... }:

{
  imports = [
    ./git.nix
    ./gh.nix
    ./neovim.nix
    ./ssh.nix
  ];
}
