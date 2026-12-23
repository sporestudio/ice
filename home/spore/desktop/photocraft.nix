# PhotoCraft, installed the way its docs describe: the package from its own
# flake in environment.systemPackages. Desktop and portal configuration
# (their "host responsibilities") come from the GNOME module.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: {
  options.ice.desktop.photocraft.enable = lib.mkEnableOption "PhotoCraft";

  config = lib.mkIf config.ice.desktop.photocraft.enable {
    environment.systemPackages = [
      inputs.photocraft.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}