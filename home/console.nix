# GNOME Console colors: Light Owl, from the Night Owl VS Code theme.
# https://github.com/sdras/night-owl-vscode-theme
{ lib, ... }:

let
  inherit (lib.hm.gvariant) mkDictionaryEntry mkTuple mkVariant;

  # "#rrggbb" -> (r, g, b), each from 0.0 to 1.0.
  rgb =
    hex:
    mkTuple (
      map (i: lib.fromHexString (builtins.substring i 2 hex) / 255.0) [
        1
        3
        5
      ]
    );

  dict = lib.mapAttrsToList (
    name: value:
    mkDictionaryEntry [
      name
      (mkVariant value)
    ]
  );

  uuid = "9b0d9a1c-6f0e-4c53-8a53-1d2f0c6b7e41"; # arbitrary, but must stay unique

  lightOwl = dict {
    foreground = rgb "#403f53";
    background = rgb "#f6f6f6";
    transparency = 0.0;
    colours = map rgb [
      "#403f53" # black
      "#de3d3b" # red
      "#08916a" # green
      "#8f6b00" # yellow (darker than Light Owl's #e0af02, which is hard to read)
      "#288ed7" # blue
      "#d6438a" # magenta
      "#2aa298" # cyan
      "#93a1a1" # white
      # Bright variants, same as above.
      "#403f53"
      "#de3d3b"
      "#08916a"
      "#8f6b00"
      "#288ed7"
      "#d6438a"
      "#2aa298"
      "#93a1a1"
    ];
  };
in
{
  dconf.settings."org/gnome/Console" = {
    theme = "day";
    livery = uuid;
    custom-liveries = dict {
      ${uuid} = dict {
        inherit uuid;
        name = "Light Owl";
        day = lightOwl;
        night = lightOwl; # required by Console
      };
    };
  };
}
