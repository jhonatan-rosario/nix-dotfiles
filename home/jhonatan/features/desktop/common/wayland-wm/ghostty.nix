{ ... }:

{
  xdg.mimeApps = {
    associations.added = {
      "x-scheme-handler/terminal" = "com.mitchellh.ghostty.desktop";
    };
    defaultApplications = {
      "x-scheme-handler/terminal" = "com.mitchellh.ghostty.desktop";
    };
  };

  programs.ghostty = {
    enable = true;
    enableBashIntegration = true;
    systemd.enable = true;
    settings = {
      theme = "noctalia";
      font-family = "FiraCode Nerd Font";
      font-size = 12;
      window-decoration = false;
      cursor-style = "block";
      confirm-close-surface = false;
    };
  };
}
