{
  config,
  lib,
  pkgs,
  username,
  ...
}: {
  options.ice.virtualisation.docker.enable = lib.mkEnableOption "Docker";

  config = lib.mkIf config.ice.virtualisation.docker.enable {
    virtualisation.docker = {
      enable = true;
      autoPrune = {
        enable = true;
        dates = "weekly";
      };
    };

    # Being in the docker group is equivalent to being root
    users.users.${username}.extraGroups = ["docker"];

    environment.systemPackages = [pkgs.docker-compose];
  };
}
