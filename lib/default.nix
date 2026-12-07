{inputs}: {
  # Builds the NixOS system defined in hosts/<hostname>.
  #
  # Every host gets all the shared modules in modules/nixos; most of them are
  # disabled by default and the host turns on what it needs through the
  # `ice.*` options.
  #
  # `inputs`, `hostname` and `username` reach every module as arguments.
  mkHost = {
    hostname,
    username ? "spore",
  }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs hostname username;};
      modules = [
        ../modules/nixos
        ../hosts/${hostname}
      ];
    };
}
