{
  inputs,
  username,
  ...
}: {
  nixpkgs = {
    config.allowUnfree = true;
    overlays = import ../../../overlays {inherit inputs;};
  };

  nix = {
    # Everything comes from the flake: no channels. `nix-shell -p` and
    # `nix run nixpkgs#...` still use the flake's nixpkgs (set by nixosSystem).
    channel.enable = false;

    # Hard-links identical files in the store (runs on a timer)
    optimise.automatic = true;

    settings = {
      experimental-features = ["nix-command" "flakes"];
      # Lets wheel users use extra substituters and `nix copy` without sudo
      trusted-users = ["root" "@wheel"];
      warn-dirty = false;
    };
  };

  # nh: nicer wrapper around nixos-rebuild (diffs, progress) plus automatic
  # garbage collection. Usage: `nh os switch`, `nh os switch --update`.
  # Do not enable nix.gc as well: nh.clean replaces it.
  programs.nh = {
    enable = true;
    # Where this repository is cloned on the machine
    flake = "/home/${username}/nixos-config/ice";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 7d --keep 5";
    };
  };
}
