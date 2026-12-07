{pkgs, ...}: {
  home.packages = with pkgs; [
    ansible
    cloudflared
    kubectl
    kubernetes-helm
    lazydocker
  ];
}
