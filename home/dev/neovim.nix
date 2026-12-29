# Neovim, the default editor ($EDITOR and $VISUAL).
{ ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    # wl-clipboard, so yanks reach the GNOME clipboard.
    waylandSupport = true;

    initLua = ''
      local opt = vim.opt

      vim.g.mapleader = " "

      opt.number = true
      opt.signcolumn = "yes"
      opt.scrolloff = 8

      -- 2-space indentation unless the file type says otherwise.
      opt.expandtab = true
      opt.shiftwidth = 2
      opt.tabstop = 2

      -- Case-insensitive search unless the pattern has capitals.
      opt.ignorecase = true
      opt.smartcase = true

      opt.clipboard = "unnamedplus" -- share the system clipboard
      opt.undofile = true -- keep undo history between sessions
    '';
  };
}
