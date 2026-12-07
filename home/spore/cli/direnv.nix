# Loads each project's devShell when you cd into it (`use flake` in .envrc).
# Fish integration is always on.
{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    # No "direnv: loading..." / "direnv: export +AR +AS ..." messages
    silent = true;
  };
}
