# fish only. Tools that also work with other shells (starship, zoxide,
# eza...) live in ../cli and hook into fish by themselves.
{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting
    '';
  };
}
