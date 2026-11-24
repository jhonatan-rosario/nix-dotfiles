{ ... }: {
  # Set as default terminal
  xdg.mimeApps = {
    associations.added = {
      "x-scheme-handler/terminal" = "Alacritty.desktop";
    };
    defaultApplications = {
      "x-scheme-handler/terminal" = "Alacritty.desktop";
    };
  };

  programs.alacritty = {
    enable = true;
    settings = {
      general = {
        import = [
          "~/.config/alacritty/themes/noctalia.toml"
        ];
      };
      font = {
        size = 14;
        normal = {
          family = "FiraCode Nerd Font Mono";
          style = "Regular";
        };
        bold = {
          family = "FiraCode Nerd Font Mono";
          style = "Bold";
        };
      };
      window = {
        padding = {
          x = 24;
          y = 26;
        };
      };

      cursor = {
        style = {
          shape = "Beam";
        };
      };
    };
  };
}
