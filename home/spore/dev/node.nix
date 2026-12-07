{pkgs, ...}: {
  home.packages = with pkgs; [
    nodejs
    pm2
    pnpm
    prettierd
  ];
}
