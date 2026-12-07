{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf config.ice.desktop.enable {
    fonts = {
      enableDefaultPackages = true;

      packages = with pkgs; [
        nerd-fonts.geist-mono # kitty, VSCode
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
      ];

      fontconfig.defaultFonts = {
        monospace = ["GeistMono Nerd Font"];
        emoji = ["Noto Color Emoji"];
      };
    };
  };
}
