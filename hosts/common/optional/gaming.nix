{
  pkgs,
  ...
}:
{
  # Configurações do Steam
  programs.steam = {
    enable = true;
    # package = pkgs.steam.override {
    #   extraArgs = "-cef-disable-gpu-compositing";
    # };
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    gamescopeSession.enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
    protontricks.enable = true;
  };

  # Gamescope com privilégios de tempo real (cap_sys_nice)
  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  # Feral GameMode daemon (otimização de CPU/prioridade durante jogos)
  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings = {
      general = {
        renice = 10;
      };
      custom = {
        start = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'Modo de Jogo Ativado' -i input-gaming -t 2000";
        end = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'Modo de Jogo Desativado' -i input-gaming -t 2000";
      };
    };
  };

  # Suporte a Gamepads e Controles
  # Udev rules oficiais do Steam para DualSense, Xbox e genéricos
  hardware.steam-hardware.enable = true;
  # Driver aprimorado para controles Xbox Bluetooth (vibração e nível de bateria)
  hardware.xpadneo.enable = true;
  # Regras udev e utilitário para controle DualSense do PS5
  services.udev.packages = [ pkgs.dualsensectl ];

  # Drivers gráficos e aceleração Vulkan / 32-bit (RADV é o padrão para AMD)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      vulkan-loader
      vulkan-tools
      libva-utils
      clinfo
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      vulkan-loader
    ];
  };

  # Ajustes de Kernel & Performance para Jogos (Sysctl)
  boot.kernel.sysctl = {
    # Essencial para jogos modernos (Unreal Engine 5, DayZ, Hogwarts Legacy, Starfield, etc.)
    "vm.max_map_count" = 2147483642;
    # Aumenta o limite de descritores de arquivo abertos
    "fs.file-max" = 524288;
    # Previne stuttering em jogos Windows com split locks
    "kernel.split_lock_mitigate" = 0;
  };

  # Limites PAM (nofile) para suporte perfeito a esync e fsync no Wine/Proton
  security.pam.loginLimits = [
    {
      domain = "@users";
      type = "hard";
      item = "nofile";
      value = "1048576";
    }
    {
      domain = "@users";
      type = "soft";
      item = "nofile";
      value = "1048576";
    }
  ];

  # Pacotes de sistema adicionais para jogos
  environment.systemPackages = with pkgs; [
    mangohud
    dualsensectl
    vulkan-tools
  ];
}
