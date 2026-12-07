[![built with nix](https://builtwithnix.org/badge.svg)](https://builtwithnix.org)
[![check](https://github.com/sporestudio/ice/actions/workflows/check.yml/badge.svg)](https://github.com/sporestudio/ice/actions/workflows/check.yml)

<h1 align="center">Ice</h1>

My personal NixOS and Home Manager configuration, built with flakes.

> [!NOTE]
>
> - **OS:** NixOS 26.05
> - **Desktop:** GNOME
> - **Shell:** fish + starship
> - **Terminal:** kitty
> - **Editor:** VSCodium
> - **Theme:** Catppuccin Mocha

## Layout

```
.
├── flake.nix              # inputs and outputs only
├── lib/                   # helpers (mkHost)
├── overlays/              # overlays applied to nixpkgs
├── hosts/
│   └── <hostname>/        # what each machine has: hardware + enabled ice.* options
├── modules/
│   ├── nixos/             # how each feature is configured (system)
│   │   ├── core/          #   always on: boot, nix, locale, users, networking...
│   │   ├── desktop/       #   ice.desktop.*: GNOME, fonts, audio
│   │   ├── hardware/      #   ice.hardware.*: bluetooth, printing, firmware
│   │   ├── virtualisation/#   ice.virtualisation.*: docker
│   │   └── home-manager.nix
│   └── home/              # reusable Home Manager options (ice.theme)
└── home/
    └── <user>/            # user configuration (Home Manager)
        ├── cli/           #   command-line programs
        ├── desktop/       #   GNOME through dconf
        ├── dev/           #   toolchains per language
        ├── editors/       #   VSCodium
        ├── gui/           #   graphical programs (kitty, brave)
        ├── services/      #   systemd user services
        ├── shell/         #   fish
        └── packages.nix   #   packages with no configuration
```

## Usage

```sh
# First time (or without nh)
sudo nixos-rebuild switch --flake .#ice-vm

# Afterwards
nh os switch            # apply
nh os switch --update   # update the inputs and apply
nix flake check         # evaluate everything without building
nix fmt                 # format with alejandra
```

### Adding a machine

1. Create `hosts/<name>/` with its `hardware-configuration.nix`
   (`nixos-generate-config --show-hardware-config`).
2. Write `hosts/<name>/default.nix` with the `ice.*` options it needs.
3. Add `<name> = iceLib.mkHost {hostname = "<name>";};` to `flake.nix`.

## Author

[Sporestudio](https://www.github.com/sporestudio)
