# Shared NixOS modules, imported by every host (see lib/default.nix).
#
# - core/: always on, the base of any machine.
# - the rest: off by default, turned on per host with `ice.*` options.
{
  imports = [
    ./core
    ./desktop
    ./hardware
    ./virtualisation
    ./development.nix
    ./home-manager.nix
  ];
}
