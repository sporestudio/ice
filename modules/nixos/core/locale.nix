{lib, ...}: {
  # mkDefault: a host that lives elsewhere can override it
  time.timeZone = lib.mkDefault "Europe/Madrid";

  i18n.defaultLocale = "es_ES.UTF-8";

  # Spanish keyboard on the TTY and on the graphical session
  console.keyMap = "es";
  services.xserver.xkb.layout = "es";
}
