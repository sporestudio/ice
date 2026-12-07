# Home Manager as a NixOS module: `nixos-rebuild switch` also applies the
# user configuration in home/<username>.
{
  inputs,
  username,
  ...
}: {
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  home-manager = {
    # Same pkgs as NixOS: same overlays and allowUnfree (see core/nix.nix)
    useGlobalPkgs = true;
    # Install user packages in /etc/profiles instead of ~/.nix-profile
    useUserPackages = true;
    # If a file Home Manager wants to create already exists, rename it
    # instead of failing the switch
    backupFileExtension = "hm-bak";

    extraSpecialArgs = {inherit inputs username;};
    users.${username} = ../../home/${username};
  };
}
