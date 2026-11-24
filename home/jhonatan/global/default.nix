{
  inputs,
  lib,
  pkgs,
  config,
  outputs,
  ...
}:
{
  imports = [
    inputs.impermanence.homeManagerModules.impermanence
    # inputs.sops-nix.homeManagerModules.sops
    ../features/cli
  ]
  ++ (builtins.attrValues outputs.homeManagerModules);

  nix = {
    package = lib.mkDefault pkgs.nix;
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
        "ca-derivations"
      ];
      warn-dirty = false;
    };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  programs.home-manager.enable = true;

  sops = {
    defaultSopsFile = ../secrets.yaml;
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
  };

  home = {
    username = lib.mkDefault "jhonatan";
    homeDirectory = lib.mkDefault "/home/${config.home.username}";
    stateVersion = lib.mkDefault "25.11";
    sessionPath = [ "$HOME/.local/bin" ];
    sessionVariables = {
      FLAKE = "$HOME/nix";
      NIXPKGS_ALLOW_UNFREE = "1";
      NIXOS_OZONE_WL = "1";
      GTK_IM_MODULE = "simple"; # Para corrigir problema de dead keys no terminal ghostty
      XCOMPOSEFILE = "${config.home.homeDirectory}/.XCompose";
    };

    keyboard = {
      layout = "us,us,br";
      variant = "altgr-intl,intl,";
    };

    # Fix "ç" in us intl variant
    file.".XCompose".text = ''
      include "%L"
      <dead_acute> <c> : "ç" U00e7
      <dead_acute> <C> : "Ç" U00c7
    '';

    packages = with pkgs; [
      gcr
    ];

    persistence = {
      "/persist".directories = [
        "Documents"
        "Downloads"
        "Pictures"
        "Videos"
        "nix"
        "dev"
        ".config/xfce4/xfconf" # Thunar
        ".config/Thunar/" # Thunar
        ".local/share/keyrings" # GNOME keyring
        ".config/sops"
        ".local/share/nix" # trusted settings and repl history
        ".cache/mesa_shader_cache" # Mesa shader cache
        ".cache/radv_builtin_shaders" # Radv shader cache
      ];
    };
  };

  dconf.settings = {
    "org/virt-manager/virt-manager/connections" = {
      autoconnect = [ "qemu:///system" ];
      uris = [ "qemu:///system" ];
    };
  };
}
