# Global toolchains: handy for quick scripts and for the editor.
# For real projects, prefer a flake.nix with a devShell per project plus
# `use flake` in its .envrc: each project then pins its own versions.
{
  imports = [
    ./common.nix
    ./devops.nix
    ./go.nix
    ./nix.nix
    ./node.nix
    ./python.nix
    ./rust.nix
  ];
}
