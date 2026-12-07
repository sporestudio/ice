# fish only. Tools that also work with other shells (starship, zoxide,
# eza...) live in ../cli and hook into fish by themselves.
{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting
    '';

    # Abbreviations expand when you press space, so history keeps the full command
    shellAbbrs = {
      # NixOS (nh reads the flake path from NH_FLAKE, see modules/nixos/core/nix.nix)
      rebuild = "nh os switch";
      upgrade = "nh os switch --update";
      clean = "nh clean all --keep 5";

      # git
      g = "git";
      ga = "git add";
      gc = "git commit";
      gco = "git checkout";
      gd = "git diff";
      gl = "git log --oneline --graph";
      gp = "git push";
      gpl = "git pull";
      gs = "git status";
      gsw = "git switch";
    };
  };
}
