# AGENTS.md

Personal NixOS + Home Manager flake. Targets **NixOS 26.05 / Home Manager release-26.05**:
check option names against those releases (e.g. `programs.git.settings`,
`programs.ssh.settings`, `programs.vscodium`, `programs.go.env`); avoid deprecated ones.

## Layout rules
- `hosts/<name>/`: only what a machine has (hardware + `ice.*` toggles).
- `modules/nixos/`: how features work. `core/` is always on; everything else is
  behind an `ice.*` option (`lib.mkEnableOption` + `lib.mkIf`).
- `home/spore/`: user config, one file per program in `cli/`, `gui/`, `dev/`...
  Every folder has a `default.nix` with alphabetically sorted `imports`.
- Packages with no config go in `home/spore/packages.nix`; dev tools in `home/spore/dev/`.
- System packages are kept minimal; user tools belong to Home Manager.
- Never edit `hosts/*/hardware-configuration.nix` (generated) or bump any `stateVersion`.
- Code comments in English.

## Commands
- Evaluate: `nix flake check`
- Format: `nix fmt .` (the path is required: without it alejandra waits on stdin).
  CI runs `nix fmt -- --check .` and fails on unformatted files.
- Apply (in the NixOS VM only): `nh os switch`; update inputs: `nh os switch --update`.
- The development host is Arch **without Nix**. To evaluate there, use the
  `nixos/nix` Docker image on a copy of the repo.

## Gotchas
- Flakes only see files tracked by git: `git add` new files before evaluating.
- Home Manager runs as a NixOS module: there is no `home-manager` command.
- Files managed by Home Manager are read-only symlinks; change the `.nix`, not the file.
- `programs.eza` aliases are `mkDefault`; ours in `shell/aliases.nix` override them.

## Git
- Conventional Commits with scope: `feat(home-manager): ...`, `fix(system): ...`,
  `chore(flake): ...`, `docs(readme): ...`.
- Work on a branch, open a PR, merge when CI passes. Releases: SemVer tags (`v0.2.0`).
- Never commit secrets or keys.