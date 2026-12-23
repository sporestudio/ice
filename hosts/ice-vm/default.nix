# VirtualBox VM used to develop and test this configuration.
#
# A host only says *what* the machine has; *how* each feature is configured
# lives in modules/nixos.
{
  imports = [
    ./hardware-configuration.nix
  ];

  ice = {
    desktop.gnome.enable = true;
    desktop.photocraft.enable = true;
    development.enable = true;
    virtualisation.docker.enable = true;

    # Real hardware only:
    # hardware.bluetooth.enable = true;
    # hardware.printing.enable = true;
    # hardware.firmware.enable = true;
  };

  # Release this machine was first installed with. Do NOT bump it on upgrades:
  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.05";
}
