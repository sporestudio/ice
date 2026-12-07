{pkgs, ...}: {
  home.packages = with pkgs; [
    # pip does not work on the Nix python (read-only): for libraries use uv,
    # poetry or a devShell. These are only for the global REPL.
    (python3.withPackages (ps:
      with ps; [
        ipython
        requests
        rich
      ]))

    poetry
    uv

    basedpyright
    mypy
    ruff
  ];

  home.sessionVariables = {
    # uv uses the Nix python instead of downloading its own
    UV_PYTHON_DOWNLOADS = "never";
    UV_PYTHON_PREFERENCE = "only-system";
    POETRY_VIRTUALENVS_IN_PROJECT = "true";
  };
}
