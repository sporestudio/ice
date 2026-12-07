# Minimal set of tools to administer the machine, even as root or without a
# user session. Everything else belongs to the user, in Home Manager.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    curl
    file
    git
    htop
    pciutils
    tree
    usbutils
    wget
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  # Compressed swap in RAM (the machine has no swap partition)
  zramSwap.enable = true;

  # Weekly TRIM for SSDs; harmless elsewhere
  services.fstrim.enable = true;
}
