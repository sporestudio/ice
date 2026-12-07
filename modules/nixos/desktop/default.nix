{lib, ...}: {
  imports = [
    ./audio.nix
    ./fonts.nix
    ./gnome.nix
  ];

  # Common to any graphical desktop. Desktop environments (gnome.nix) turn it
  # on by themselves.
  options.ice.desktop.enable = lib.mkEnableOption "common graphical desktop settings (audio, fonts)";
}
