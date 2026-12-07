# Replaces cd: `cd foo` jumps to the most used directory matching "foo".
{
  programs.zoxide = {
    enable = true;
    options = ["--cmd cd"];
  };
}
