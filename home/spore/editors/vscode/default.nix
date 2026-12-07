# VSCodium (VSCode without Microsoft telemetry). programs.vscodium writes to
# its own paths (~/.vscode-oss, ~/.config/VSCodium).
{
  imports = [
    ./extensions.nix
    ./settings.nix
  ];

  programs.vscodium = {
    enable = true;

    # argv.json: keep credentials (GitHub, extensions) in the GNOME keyring
    argvSettings.password-store = "gnome-libsecret";
  };
}
