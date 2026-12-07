# Overlays applied to nixpkgs, both for NixOS and Home Manager
# (home-manager.useGlobalPkgs shares the same pkgs).
{inputs}: [
  inputs.nix-vscode-extensions.overlays.default # pkgs.vscode-marketplace
  inputs.rust-overlay.overlays.default # pkgs.rust-bin
]
