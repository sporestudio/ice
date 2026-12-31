{username, ...}: {
  imports = [
    ../../modules/home
    ./cli
    ./desktop
    ./dev
    ./editors
    ./gui
    ./services
    ./shell
    ./packages.nix
    ./xdg.nix
  ];

  # Optional user features (options declared in ./desktop, ../../modules/home...)
  ice = {
    desktop.photocraft.enable = true;
  };

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    extraOutputsToInstall = ["doc" "devdoc"];

    # Home Manager release this configuration was first written for.
    # Do NOT bump it on upgrades: read the release notes first.
    stateVersion = "26.05";
  };
}
