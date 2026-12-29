# .dotfiles

My personal NixOS setup: one desktop (`archie`), configured with a flake and
standalone Home Manager on `nixos-unstable`.

## What's inside

- **Desktop:** GNOME with most default apps removed, FiraCode Nerd Font
- **Terminal:** GNOME Console with [Light Owl](https://github.com/sdras/night-owl-vscode-theme) colors
- **Shell:** zsh with the Spaceship prompt and no oh-my-zsh; dash as `/bin/sh`
- **CLI tools:** eza, bat, fzf, zoxide, ripgrep, delta
- **Browser:** LibreWolf, configured through policies
- **Development:** Neovim, rootless Docker, Claude Code

## Layout

```
flake.nix        inputs and outputs
hosts/archie/    settings for this machine, including the hardware scan
modules/nixos/   system configuration, one topic per file
home/            user configuration, one topic per file
```

## Usage

| Command | What it does |
|---|---|
| `rebuild` | Apply the system and user configuration |
| `rebuild-update` | Update the flake inputs, then apply |
| `home-manager switch --flake .` | Apply only the user configuration (no sudo) |
| `nix flake check` | Check the configuration and formatting |
| `nix fmt` | Format the Nix files |

`rebuild` and `rebuild-update` are zsh aliases that expect the repository in
`~/.dotfiles`. Until they exist, run this from the repository:

```sh
sudo nixos-rebuild switch --flake .#archie
nix run home-manager/master -- switch --flake .#norton
```

## Using it yourself

This is built for my machine and **won't boot on yours as is**. It's better to
copy the parts you like. If you do want to start from the whole thing, change
at least:

- `hosts/archie/hardware-configuration.nix`: replace it with your own, from
  `nixos-generate-config`
- `modules/nixos/boot.nix`: the encrypted disk IDs
- `home/dev/git.nix`: the Git name and email
- The user name `norton` and the host name `archie`, wherever they appear
- `modules/nixos/desktop.nix`: turn off automatic login if your disk isn't
  encrypted

## License

[Unlicense](LICENSE): public domain. Do whatever you want with it.
