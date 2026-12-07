# System-level support for development. Toolchains and dev tools are NOT
# installed here: they belong to the user (home/<user>/dev) or, better, to
# each project's devShell, loaded with direnv.
{
  config,
  lib,
  ...
}: {
  options.ice.development.enable = lib.mkEnableOption "system-level support for development";

  config = lib.mkIf config.ice.development.enable {
    # Runs prebuilt dynamic binaries that expect a standard Linux layout:
    # LSPs downloaded by VSCode, tools installed by uv/npm/cargo, etc.
    programs.nix-ld.enable = true;

    # man pages for libraries and system calls (man 2 open, man 3 printf...)
    documentation.dev.enable = true;
  };
}
