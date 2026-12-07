# User side of GNOME, declared through dconf.
# To find a key: change it in Settings while running `dconf watch /`, or
# browse it with dconf-editor.
{
  lib,
  pkgs,
  ...
}: let
  extensions = with pkgs.gnomeExtensions; [
    appindicator # tray icons
    caffeine # keep the screen awake on demand
  ];
in {
  home.packages = extensions;

  dconf.settings = {
    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = map (e: e.extensionUuid) extensions;
      favorite-apps = [
        "brave-browser.desktop"
        "kitty.desktop"
        "codium.desktop"
        "org.gnome.Nautilus.desktop"
      ];
    };

    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      enable-hot-corners = false;
      clock-show-weekday = true;
      show-battery-percentage = true;
      monospace-font-name = "GeistMono Nerd Font 11";
    };

    "org/gnome/desktop/input-sources".sources = [
      (lib.hm.gvariant.mkTuple ["xkb" "es"])
    ];

    "org/gnome/desktop/wm/preferences".button-layout = "appmenu:minimize,maximize,close";

    "org/gnome/mutter" = {
      edge-tiling = true;
      dynamic-workspaces = true;
    };

    "org/gnome/desktop/peripherals/touchpad".tap-to-click = true;

    # Super+Return opens kitty
    "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [
      "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/terminal/"
    ];
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/terminal" = {
      name = "Terminal";
      command = "kitty";
      binding = "<Super>Return";
    };
  };
}
