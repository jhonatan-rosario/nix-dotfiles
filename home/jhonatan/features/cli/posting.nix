{
  config,
  lib,
  pkgs,
  ...
}:
let
  hasColorScheme = config ? colorScheme && config.colorScheme != null;
  palette =
    if hasColorScheme then
      config.colorScheme.palette
    else
      {
        base00 = "24273a";
        base01 = "1e2030";
        base02 = "363a4f";
        base03 = "494d64";
        base04 = "5b6078";
        base05 = "cad3f5";
        base06 = "f4dbd6";
        base07 = "b7bdf8";
        base08 = "ed8796";
        base09 = "f5a97f";
        base0A = "eed49f";
        base0B = "a6da95";
        base0C = "8bd5ca";
        base0D = "8aadf4";
        base0E = "c6a0f6";
        base0F = "f0c6c6";
      };
in
{
  programs.posting = {
    enable = true;

    settings = {
      theme = "catppuccin-macchiato";
      use_host_environment = true;
      watch_env_files = true;
      watch_collection_files = true;
      response = {
        prettify_json = true;
        show_size_and_time = true;
      };
    };

    themes = {
      catppuccin-macchiato = {
        name = "catppuccin-macchiato";
        primary = "#${palette.base0D}"; # blue
        secondary = "#${palette.base0D}";
        accent = "#${palette.base07}"; # lavender
        background = "#${palette.base00}"; # base
        surface = "#${palette.base02}"; # surface
        error = "#${palette.base08}"; # red
        success = "#${palette.base0B}"; # green
        warning = "#${palette.base0A}"; # yellow
        dark = true;

        text_area = {
          cursor = "reverse #${palette.base06}";
          cursor_line = "underline #${palette.base05}";
          selection = "reverse #${palette.base04}";
          gutter = "bold #${palette.base0B}";
          matched_bracket = "reverse #${palette.base07}";
        };

        url = {
          base = "italic #${palette.base0D}";
          protocol = "bold #${palette.base0C}";
          separator = "#${palette.base05}";
        };

        syntax = {
          json_key = "italic #${palette.base0D}";
          json_number = "#${palette.base09}";
          json_string = "#${palette.base0B}";
          json_boolean = "#${palette.base0C}";
          json_null = "#${palette.base04}";
        };

        method = {
          get = "bold #${palette.base0D}";
          post = "bold #${palette.base0B}";
          put = "bold #${palette.base0A}";
          delete = "bold #${palette.base08}";
          patch = "bold #${palette.base0C}";
          options = "bold #${palette.base07}";
          head = "bold #${palette.base0E}";
        };
      };
    };
  };

  programs.fish.shellAbbrs = {
    po = "posting";
  };

  home.persistence."/persist" = {
    directories = [
      ".local/share/posting"
      ".config/posting"
    ];
  };
}
