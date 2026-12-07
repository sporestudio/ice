{
  programs.gh = {
    enable = true;

    settings = {
      git_protocol = "ssh";
      editor = "nvim";

      aliases = {
        co = "pr checkout";
        pv = "pr view --web";
      };
    };

    # Use hg as git credential manager for github.com
    gitCredentialHelper.enable = true;
  };
}
