# Python interpreter for scripts and one-off tooling. Project dependencies
# belong in a per-project dev shell or virtualenv, not here.
{ pkgs, ... }:

{
  home.packages = [ pkgs.python3 ];
}
