# System fonts, including Nerd Fonts for terminal glyphs used by starship,
# eza and other tools in home/shell.nix.
{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.symbols-only # icon glyphs to patch into non-Nerd fonts
    ];

    # Resolve the generic "Monospace" alias — used by GNOME Console and most
    # terminals — to the Nerd Font, so icon glyphs render out of the box.
    # (fontconfig still auto-falls-back to other fonts for missing glyphs.)
    fontconfig.defaultFonts.monospace = [ "JetBrainsMono Nerd Font Mono" ];
  };
}
