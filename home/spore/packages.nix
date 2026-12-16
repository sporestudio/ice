# User packages that need no configuration. Programs with configuration get
# their own file (cli/, gui/...); dev tools live in dev/.
{
  inputs,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    # CLI utilities
    bc
    duf
    dust
    fd
    grex
    jaq
    jq
    ouch
    p7zip
    procs
    psmisc # killall, pstree, fuser
    ripgrep
    rsync
    sd
    speedtest-cli
    trash-cli
    unrar
    unzip
    xh
    yq
    zip

    # System
    libnotify
    openssl
    wl-clipboard

    # Media
    ffmpeg-full
    ffmpegthumbnailer
    ghostscript
    imagemagick
    yt-dlp

    # Documents
    typst

    # Desktop apps
    amberol
    beekeeper-studio
    celluloid
    discord
    foliate
    hoppscotch
    obsidian
    postman
    pwvucontrol
    slack
    telegram-desktop
    upscayl
    pear-desktop # YouTube Music (formerly youtube-music)

    # From flake inputs
    inputs.photocraft.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
