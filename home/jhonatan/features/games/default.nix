{
  pkgs,
  ...
}:
{
  # Configuração do MangoHud (Overlay de FPS, temperaturas, métricas e telemetria)
  programs.mangohud = {
    enable = true;
    enableSessionWide = false; # Ativado sob demanda ou via 'mangohud %command%'
    settings = {
      legacy_layout = false;
      horizontal = false;
      round_corners = 8;
      background_alpha = "0.5";
      font_size = 22;
      position = "top-left";

      # Métricas de Desempenho
      fps = true;
      frametime = true;
      frame_timing = 1;
      fps_limit = "0";

      # CPU
      cpu_stats = true;
      cpu_temp = true;
      cpu_power = true;
      cpu_mhz = true;

      # GPU (AMD Radeon 680M)
      gpu_stats = true;
      gpu_temp = true;
      gpu_power = true;
      gpu_core_clock = true;
      gpu_mem_clock = true;

      # Memória e Bateria
      vram = true;
      ram = true;
      battery = true;
      battery_icon = true;

      # Integrações
      gamemode = true;
      vkbasalt = true;

      # Atalhos do HUD
      toggle_hud = "Shift_R+F12";
      toggle_fps_limit = "Shift_L+F1";
    };
  };

  # Ferramentas de jogos para o usuário
  home.packages = with pkgs; [
    protonup-qt # Interface para baixar/gerenciar GE-Proton, Wine-GE, etc.
    goverlay # Interface visual para customizar MangoHud e vkBasalt
    dualsensectl # Utilitário CLI para controle DualSense do PS5 (bateria, LEDs, triggers)
  ];

  # Persistência com Impermanence para dados de jogos e saves
  home.persistence."/persist" = {
    directories = [
      ".local/share/Steam"
      ".config/Steam"
      ".config/MangoHud"
      ".config/goverlay"
      ".local/share/vulkan"
      "Games"
    ];
  };
}
