# System side of GNOME. The user side (extensions, keybindings, appearance)
# lives in home/<user>/desktop/gnome.nix, through dconf.
{
  config,
  lib,
  pkgs,
  ...
}: {
  options.ice.desktop.gnome.enable = lib.mkEnableOption "the GNOME desktop";

  config = lib.mkIf config.ice.desktop.gnome.enable {
    ice.desktop.enable = true;

    services = {
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;

      # Needed by the AppIndicator extension (tray icons of Discord, Slack...)
      udev.packages = [pkgs.gnome-settings-daemon];
    };

    environment.gnome.excludePackages = with pkgs; [
      epiphany # Brave is the browser
      gnome-tour
    ];

    environment.systemPackages = with pkgs; [
      dconf-editor # find the dconf keys to put in home/<user>/desktop/gnome.nix
      gnome-tweaks
    ];
  };
}
