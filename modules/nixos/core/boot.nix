{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        # Keeps /boot from filling up with old generations
        configurationLimit = 10;
        # Editing kernel params at boot allows getting a root shell
        editor = false;
      };
      efi.canTouchEfiVariables = true;
      timeout = 3;
    };

    tmp.cleanOnBoot = true;
  };
}
