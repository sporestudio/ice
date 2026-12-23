# PhotoCraft, from the project's own flake, installed for the user.
# Its docs use environment.systemPackages; home.packages installs the same
# package, following the repo rule that user tools belong to Home Manager.
# Desktop and portal configuration come from the GNOME modules.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: {
  options.ice.desktop.photocraft.enable = lib.mkEnableOption "PhotoCraft";

  config = lib.mkIf config.ice.desktop.photocraft.enable {
    home.packages = [
      inputs.photocraft.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
