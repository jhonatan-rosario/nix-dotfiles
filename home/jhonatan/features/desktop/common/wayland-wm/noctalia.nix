{
  inputs,
  ...
}:
let
  noctaliaPkg = inputs.noctalia.outPath;
  nixosIcon = "${noctaliaPkg}/assets/images/distros/nixos.svg";
in
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.persistence = {
    "/persist".directories = [
      ".local/state/noctalia"
    ];
  };

  programs.noctalia = {
    enable = true;
    settings = {
      plugins = {
        source = [
          {
            enabled = true;
            kind = "git";
            name = "official";
            location = "https://github.com/noctalia-dev/official-plugins";
          }
          {
            enabled = true;
            kind = "git";
            name = "community";
            location = "https://github.com/noctalia-dev/community-plugins";
          }
        ];

        enabled = [
          "noctalia/screen_recorder"
          "noctalia/translator"
          "noctalia/notes"
          "noctalia/wallhaven"
          "cleboost/zed-provider"
        ];

      };

      shell = {
        polkit_agent = true;
        screen_corners.enabled = true;

        greeter_sync = {
          auto_sync = true;
        };

        keyboard_layout = {
          custom_labels = {
            "English (US, intl., with dead keys)" = "US (Intl)";
            "English (intl., with AltGr dead keys)" = "US";
            "Portuguese (Brazil)" = "PT";
          };
        };

        screenshot = {
          save_to_file = true;
          copy_to_clipboard = true;
          directory = "~/Pictures/Screenshots";
          filename_pattern = "Screenshot from %Y-%m-%d %H-%M-%S";
          annotate = true;
          show_cursor = false;
          close_on_copy = true;
          close_on_save = true;
          confirm_region = true;
        };
      };

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";

        templates = {
          enable_builtin_templates = true;
          builtin_ids = [
            "alacritty"
            "btop"
            "cava"
            "ghostty"
            "gtk3"
            "gtk4"
            "helix"
            "kitty"
            "niri"
            "qt"
            "kcolorscheme"
            "starship"
          ];
          enable_community_templates = true;
          community_ids = [
            "bat"
            "claude-code"
            "codex"
            "fastfetch"
            "fzf"
            "herdr"
            "micro"
            "pywalfox"
            "qutebrowser"
            "superfile"
            "yazi"
            "zathura"
            "zed"
            "zen-browser"
          ];
        };
      };

      wallpaper = {
        directory = "/home/jhonatan/nix/wallpapers";
        directory_dark = "/home/jhonatan/nix/wallpapers";
        directory_light = "/home/jhonatan/nix/wallpapers";
        default.path = "/home/jhonatan/nix/wallpapers/wallhaven_w5lpm6.png";
        transition_on_startup = false;
      };

      backdrop = {
        enabled = true;
        blur_intensity = 0.5;
        tint_intensity = 0.3;
      };

      osd.kinds = {
        media = false;
      };

      battery = {
        warning_threshold = 30;
      };

      dock = {
        enabled = true;
        auto_hide = true;
        reserve_space = false;
      };

      location = {
        auto_locate = true;
      };

      bar.default = {
        border = "on_surface";
        border_width = 1.5;
        margin_edge = 6;
        margin_ends = 10;
        concave_edge_corners = false;
        panel_overlap = 2;

        start = [
          "launcher"
          "workspaces"
          "active_window"
          "media"
        ];

        center = [
          "date"
          "clock"
          "weather"
          "notifications"
        ];

        end = [
          "tray"
          "keyboard_layout"
          "temp"
          "cpu"
          "ram"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "battery"
          "session"
        ];
      };

      widget = {
        clock = {
          anchor = true;
          timezone = "America/Sao_Paulo";
          tooltip_format = "%A %D - %H:%M";
        };

        date = {
          timezone = "America/Sao_Paulo";
        };

        launcher = {
          custom_image = nixosIcon;
          custom_image_colorize = true;
        };

        media = {
          hide_when_no_media = true;
        };

        network = {
          show_label = false;
        };

        tray = {
          drawer = true;
        };

        weather = {
          show_condition = false;
        };

        bluetooth = {
          hide_when_no_connected_device = true;
        };

        keyboard_layout = {
          hide_when_single_layout = true;
        };
      };

      lockscreen_widgets = {
        enabled = true;
        schema_version = 2;
      };
    };
  };
}
