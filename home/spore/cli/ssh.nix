# The SSH agent is GNOME's (gcr-ssh-agent), started by the system.
# Options use OpenSSH's own directive names: see `man ssh_config`.
{
  programs.ssh = {
    enable = true;
    # Home Manager's old implicit defaults are deprecated: declare them here
    enableDefaultConfig = false;

    settings."*" = {
      AddKeysToAgent = "yes";
      ServerAliveInterval = 60;
      ServerAliveCountMax = 3;
      # Reuse one connection for several sessions to the same host
      ControlMaster = "auto";
      ControlPath = "~/.ssh/master-%r@%n:%p";
      ControlPersist = "10m";
    };
  };
}
