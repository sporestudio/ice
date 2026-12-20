{pkgs, ...}: {
  programs.vscodium = {
    # Lets you also install extensions from the UI (not reproducible)
    mutableExtensionsDir = true;
    # pkgs.vscode-marketplace comes from nix-vscode-extensions (see overlays/)
    profiles.default.extensions = with pkgs.vscode-marketplace; [
      alefragnani.project-manager
      anthropic.claude-code
      astro-build.astro-vscode
      bradlc.vscode-tailwindcss
      catppuccin.catppuccin-vsc
      catppuccin.catppuccin-vsc-icons
      cardinal90.multi-cursor-case-preserve
      charliermarsh.ruff
      christian-kohler.npm-intellisense
      christian-kohler.path-intellisense
      dbaeumer.vscode-eslint
      detachhead.basedpyright
      eamodio.gitlens
      editorconfig.editorconfig
      emeraldwalk.runonsave
      esbenp.prettier-vscode
      formulahendry.auto-complete-tag
      formulahendry.code-runner
      golang.go
      jnoortheen.nix-ide
      meganrogge.template-string-converter
      mikestead.dotenv
      mkhl.direnv
      ms-azuretools.vscode-docker
      ms-python.debugpy
      ms-python.python
      naumovs.color-highlight
      oderwat.indent-rainbow
      redhat.vscode-yaml
      renesaarsoo.sql-formatter-vsc
      rust-lang.rust-analyzer
      svelte.svelte-vscode
      vscodevim.vim
      tamasfe.even-better-toml
      usernamehw.errorlens
      yzhang.markdown-all-in-one
    ];
  };
}
