{
  config,
  pkgs,
  ...
}: let
  goPath = "${config.home.homeDirectory}/.go";
in {
  programs.go = {
    enable = true;
    env = {
      GOPATH = goPath;
      GOBIN = "${goPath}/bin";
    };
  };

  home = {
    packages = with pkgs; [
      delve
      go-tools # staticcheck
      gofumpt
      goimports-reviser
      golangci-lint
      golines
      gomodifytags
      gopls
      gotests
      gotools # goimports
      impl
      revive
    ];

    sessionPath = ["${goPath}/bin"];
  };
}
