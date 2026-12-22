# Overlays applied to nixpkgs, both for NixOS and Home Manager
# (home-manager.useGlobalPkgs shares the same pkgs).
{inputs}: [
  inputs.nix-vscode-extensions.overlays.default # pkgs.vscode-marketplace
  inputs.rust-overlay.overlays.default # pkgs.rust-bin

  # pkgs.photocraft, from the project's own flake, with a build fix
  (final: _prev: {
    photocraft = inputs.photocraft.packages.${final.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      # Upstream's [patch.crates-io] lists crates no package uses (Cargo.lock
      # marks them [[patch.unused]]). Nix only vendors used crates, so the
      # offline cargo build fails with "does not contain packages matching".
      # Drop those entries; Cargo.lock is read, not edited, so the vendor
      # consistency check still passes.
      postPatch =
        (old.postPatch or "")
        + ''
          for crate in $(grep -A1 '^\[\[patch.unused\]\]' Cargo.lock | sed -n 's/^name = "\(.*\)"$/\1/p'); do
            sed -i "/^$crate = /d" Cargo.toml
          done
        '';
    });
  })
]
