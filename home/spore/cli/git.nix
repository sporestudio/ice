{pkgs, ...}: {
  programs.git = {
    enable = true;
    package = pkgs.gitFull;

    signing = {
      format = "ssh";
      # null: gpg picks the key matching user.email. To pin it, use the ID from
      # `gpg --list-secret-keys --keyid-format=long`.
      key = "/home/spore/.ssh/id_ed25519.pub";
      signByDefault = true;
    };

    lfs = {
      enable = true;
      skipSmudge = true;
    };

    ignores = [
      "*~"
      "*.swp"
      "result"
      "result-*"
      ".direnv"
      "node_modules"
    ];

    settings = {
      user = {
        name = "spore";
        email = "jrodcas@proton.me";
      };

      credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";

      init.defaultBranch = "main";
      branch.autosetupmerge = "true";
      pull.ff = "only";
      color.ui = "auto";

      push = {
        default = "current";
        followTags = true;
        autoSetupRemote = true;
      };

      merge = {
        conflictstyle = "zdiff3";
        stat = "true";
      };

      rebase = {
        autoSquash = true;
        autoStash = true;
      };

      rerere = {
        enabled = true;
        autoupdate = true;
      };
    };
  };
}
