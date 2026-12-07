{pkgs, ...}: {
  programs.gpg.enable = true;

  # Agent that keeps the passphrase cached, so signed commits do not ask for
  # it every time. The passphrase prompt is GNOME's.
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-gnome3;
    defaultCacheTtl = 3600; # 1 h since last use
    maxCacheTtl = 28800; # 8 h at most
  };
}
