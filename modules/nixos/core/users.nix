{
  pkgs,
  username,
  ...
}: {
  users = {
    # Passwords are set with `passwd` and survive rebuilds.
    # To manage them declaratively, set this to false and use hashedPasswordFile.
    mutableUsers = true;

    users.${username} = {
      isNormalUser = true;
      description = username;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      shell = pkgs.fish;
    };
  };

  # Required for fish to be a login shell (registers it in /etc/shells)
  programs.fish.enable = true;
}
