# rust-bin comes from rust-overlay (see overlays/).
{
  config,
  pkgs,
  ...
}: {
  home = {
    packages = [
      (pkgs.rust-bin.stable.latest.default.override {
        extensions = ["rust-src" "rust-analyzer"];
      })
    ];

    # Binaries installed with `cargo install`
    sessionPath = ["${config.home.homeDirectory}/.cargo/bin"];
  };
}
