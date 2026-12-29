# System-wide editor: vim instead of nano, so root always has one. The main
# editor for daily use is Neovim, see home/dev/neovim.nix.
{ ... }:

{
  programs.nano.enable = false;
  programs.vim = {
    enable = true;
    defaultEditor = true;
  };
}
