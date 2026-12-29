# CLAUDE.md

Guidance for Claude Code (and other agents) working in this repository.

## What this is

Norton's personal **NixOS flake** configuration.

- **Host:** `archie` (single machine). **User:** `norton`.
- **Channel:** `nixos-unstable` (nixpkgs) + home-manager `master`. `stateVersion`
  is pinned at `26.05` and must **not** be bumped with the channel.
- **Home Manager runs standalone** (its own `homeConfigurations."norton"`
  output), not as a NixOS module.
- Public GitHub repo: `git@github.com:nortonbatista/.dotfiles`.

## Layout

```
flake.nix              # inputs + wiring only
hosts/archie/          # machine-specific: hostname, stateVersion, hardware scan
modules/nixos/         # system config, one concern per file (+ default.nix imports all)
modules/nixos/dev/     # system developer tooling: claude-code, mcp-nixos, docker
home/                  # user config, one concern per file (+ default.nix)
home/dev/              # developer tooling: git, gh, neovim, ssh
```

- System modules merge via `modules/nixos/default.nix`; add a new file there.
- `flake.nix` passes `specialArgs = { inherit inputs; }`, so modules can use
  flake inputs (e.g. `modules/nixos/dev/claude.nix` applies `inputs.mcp-nixos.overlays.default`).

## Commands

| Command | Scope | sudo |
|---|---|---|
| `rebuild` (alias) | system + user env | yes |
| `rebuild-update` (alias) | `nix flake update` then rebuild | yes |
| `sudo nixos-rebuild switch --flake .` | system | yes |
| `home-manager switch --flake .` | user env | no |
| `nix flake check` | validate configs + formatting | no |
| `nix fmt` | format all `.nix` files (nixfmt) | no |

## Conventions (please follow)

- **Build before switch.** Validate with `nixos-rebuild build --flake .#archie`
  and `nix flake check` before any activation. Prefer building in the background.
- **Don't run `sudo nixos-rebuild switch` yourself** — it needs a password.
  Make the change, build it, then ask the user to run the switch.
- **The flake only sees git-tracked files.** Run `git add` for new files
  *before* building, or Nix reports them as missing.
- **Verify Nix option/package names with the `nixos` MCP** (`mcp-nixos`) before
  writing them. Training data lags nixpkgs and options get renamed — this repo
  has already hit `programs.git.settings`, `services.displayManager.*`,
  `programs.ssh.settings`. Watch for deprecation warnings on every build.
- **Commit as you go, atomically** — one logical change per commit.
- **No secrets in the repo** — it's public. SSH private keys and tokens stay in
  `~/.ssh` / the system keyring. Use sops-nix or agenix if a secret ever needs
  to live in the config.
- **Flake updates are gated on a health check:** `rebuild-update` bumps
  `flake.lock` and activates but does **not** commit the lock. Commit `flake.lock`
  only after confirming the live system is healthy; otherwise
  `git restore flake.lock && rebuild`.

## Notable specifics

- Browser is **LibreWolf** (`home/librewolf.nix`), not Firefox.
- GNOME is slimmed via `environment.gnome.excludePackages` and
  `documentation.doc.enable = false` in `modules/nixos/desktop.nix`.
- `mcp-nixos` comes from its **flake overlay** (not nixpkgs, which is too old and
  fails to build on unstable). It's registered as a Claude Code MCP
  server in `.mcp.json`.
