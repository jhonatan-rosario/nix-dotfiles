{
  pkgs,
  ...
}:
{
  imports = [
    ./font.nix
    ./flatpak.nix
    ./playerctl.nix
    ./gtk.nix
    ./qt.nix
    ./onlyoffice.nix
    ./google-chrome.nix
    ./obsidian.nix
    ./zenbrowser.nix
    ./remmina.nix
    ./zed-editor.nix
    ./thunar.nix
    # ./vscode.nix
  ];

  home.packages = with pkgs; [
    libnotify
    anydesk
    jetbrains.datagrip
    galaxy-buds-client
    losslesscut-bin
    shotcut
    # winboat
    # bitwarden-desktop # Problema no build versão 2026.2.1
    # dbeaver-bin
  ];

  home.persistence."/persist".directories = [
    ".anydesk"
    "DataGripProjects"
    ".config/JetBrains"
    ".local/share/JetBrains"
    ".cache/JetBrains"
    ".java/.userPrefs/jetbrains"
  ];

  # Also sets org.freedesktop.appearance color-scheme
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
  # if config.colorscheme.mode == "dark"
  # then "prefer-dark"
  # else if config.colorscheme.mode == "light"
  # then "prefer-light"
  # else "default";

  # xdg.portal = {
  #   enable = true;
  #   config.common.default = "*";
  # };
}
