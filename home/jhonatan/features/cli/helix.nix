{
  pkgs,
  ...
}:
{
  programs.helix = {
    enable = true;

    extraPackages = with pkgs; [
      bash-language-server
      dockerfile-language-server
      lua-language-server
      marksman
      shellcheck
      shfmt
      taplo
      typescript-language-server
      vscode-langservers-extracted
      yaml-language-server
    ];

    settings = {
      theme = "noctalia";
      editor = {
        soft-wrap.enable = true;
        color-modes = true;
        line-number = "relative";
        bufferline = "multiple";
        indent-guides.render = true;
        cursor-shape = {
          normal = "block";
          insert = "bar";
          select = "underline";
        };
      };
    };

    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          language-servers = [ "nixd" ];
          formatter.command = "nixfmt";
        }
        {
          name = "bash";
          auto-format = true;
          formatter = {
            command = "shfmt";
            args = [ "-i" "2" ];
          };
        }
      ];
    };
  };
}
