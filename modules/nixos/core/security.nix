{
  security = {
    polkit.enable = true;

    sudo = {
      # Only members of wheel can even run the sudo binary
      execWheelOnly = true;
      extraConfig = ''
        Defaults lecture = never
      '';
    };
  };
}
