{
  description = "Ice — personal NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Provides pkgs.vscode-marketplace (see overlays/)
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Provides pkgs.rust-bin (see overlays/)
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # PhotoCraft (Photoshop clone in Rust), packaged by its own flake.
    # No nixpkgs follows: it needs a newer Rust than nixos-26.05 may ship,
    # so it keeps the nixpkgs its authors test with.
    photocraft.url = "github:storytold/photocraft";
  };

  outputs = {nixpkgs, ...} @ inputs: let
    iceLib = import ./lib {inherit inputs;};

    systems = ["x86_64-linux"];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
  in {
    # sudo nixos-rebuild switch --flake .#<hostname>   (or: nh os switch)
    nixosConfigurations = {
      ice-vm = iceLib.mkHost {hostname = "ice-vm";};
    };

    # nix fmt
    formatter = forAllSystems (pkgs: pkgs.alejandra);

    # nix develop (direnv loads it automatically through .envrc)
    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          alejandra
          deadnix
          nil
          statix
        ];
      };
    });
  };
}
