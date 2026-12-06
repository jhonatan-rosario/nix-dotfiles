{ config, lib, ... }:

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

  # O tema "noctalia" é gerado pelo Noctalia em runtime após o login e não é
  # persistido. Em sistema com impermanência, o `+validate-config` no onChange
  # falha no boot antes do Noctalia rodar e aborta o `home-manager-jhonatan.service`,
  # impedindo ativações posteriores como `zedSettingsActivation`.
  xdg.configFile."ghostty/config".onChange = lib.mkForce (
    lib.optionalString (config.programs.ghostty.package != null) (
      let
        validateCmd = "${lib.getExe config.programs.ghostty.package} +validate-config --config-file=\"${config.xdg.configHome}/ghostty/config\"";
        usesNoctaliaTheme = builtins.elem "noctalia" (
          lib.toList (config.programs.ghostty.settings.theme or [ ])
        );
      in
      if usesNoctaliaTheme then
        ''
          if [ -e "${config.xdg.configHome}/ghostty/themes/noctalia" ]; then
            ${validateCmd}
          fi
        ''
      else
        validateCmd
    )
  );
}
