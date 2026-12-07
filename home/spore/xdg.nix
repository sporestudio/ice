# XDG base and user directories.
#
# userDirs writes ~/.config/user-dirs.dirs (what Nautilus, the file pickers
# and `xdg-user-dir` read) and creates the folders on every switch. It also
# turns off xdg-user-dirs-update, so GNOME no longer recreates the localized
# folders (Descargas, Documentos...).
{config, ...}: let
  home = config.home.homeDirectory;
in {
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;

      desktop = "${home}/desktop";
      documents = "${home}/docs";
      download = "${home}/downs";
      music = "${home}/music";
      pictures = "${home}/pics";
      projects = "${home}/dev";
      publicShare = "${home}/public";
      templates = "${home}/templates";
      videos = "${home}/videos";
    };
  };
}
