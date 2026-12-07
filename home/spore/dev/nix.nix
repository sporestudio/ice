{pkgs, ...}: {
  home.packages = with pkgs; [
    alejandra # formatter (the one VSCode and `nix fmt` use)
    deadnix # unused code
    nil # language server
    nix-output-monitor # `nom build`: readable build output
    nix-tree # explore a derivation's dependencies
    statix # linter
  ];
}
