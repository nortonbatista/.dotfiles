# System fonts, including Nerd Fonts for terminal glyphs used by the
# prompt, eza and other tools in home/shell.nix.
{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.symbols-only # icon glyphs to patch into non-Nerd fonts
    ];

    # Font behind the generic "monospace" alias. GNOME apps use their own
    # setting instead; see home/gnome.nix.
    fontconfig.defaultFonts.monospace = [ "FiraCode Nerd Font Mono" ];
  };
}
