{
  home.sessionPath = ["$HOME/.local/bin"];

  programs.fish = {
    shellAliases = {
      cat = "bat";
      ls = "eza";
      ll = "eza --group-directories-first -la";
      lt = "eza -Tta";
      df = "duf";
      du = "du -h";
      ip = "ip --color=auto";
      grep = "grep --color=auto";
      ping = "ping -c2";
      cal = "cal --monday";
    };

    shellAbbrs = {
      # navigation
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      # system
      up = "nh os switch --update"; # antes: paru -Syu
      shut = "shutdown now";
      suspend = "systemctl suspend";
      sys = "sudo systemctl";

      # 1-word
      a = "ansible-playbook";
      c = "cd";
      d = "docker";
      g = "git";
      k = "kubectl";
      m = "make";
      q = "exit";

      # programs
      cl = "clear";
      copy = "rsync -ahP";
      move = "rsync -ahP --remove-source-files";
      dc = "docker-compose";
      ff = "fastfetch";
      h2t = "html2text";
      img = "kitten icat";
      myip = "curl ifconfig.me -w '\\n'";
      ns = "nslookup";
      pk = "pkill -i";
      py = "python3";
      py-http = "python3 -m http.server 8080";
      py-venv = "python3 -m venv";

      # git
      ga = "git add";
      gc = "git commit";
      gch = "git checkout";
      gl = "git log";
      gls = "git log --graph --oneline --decorate --all";
      gp = "git push";
      gs = "git status";
      gss = "git status --short";

      # gnome
      logout = "gnome-session-quit --no-prompt";
      settings = "gnome-control-center";
      keybindings = "gnome-control-center keyboard";
      sound = "gnome-control-center sound";
    };
  };
}
