{pkgs, ...}: {
  home.packages = with pkgs; [
    # Build
    gcc
    gnumake
    just

    # Git hooks
    lefthook
    pre-commit

    # Tooling
    act # run GitHub Actions locally
    scc # count lines of code
    watchexec # rerun a command when files change
    wrk # HTTP benchmarking

    # Backends and databases
    dbmate
    pocketbase
    redis
  ];
}
