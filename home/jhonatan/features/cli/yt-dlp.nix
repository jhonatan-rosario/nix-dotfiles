{ pkgs, ... }:
{
  programs.yt-dlp = {
    enable = true;
    settings = {
      # Gerenciador de downloads externo aria2c para conexões múltiplas mais rápidas
      downloader = [
        "aria2c"
        "dash,m3u8:native"
      ];
      downloader-args = "aria2c:'-c -j 16 -x 16 -s 16 -k 1M'";

      # Seleção de formato com a melhor qualidade de vídeo e áudio
      format = "bestvideo*+bestaudio/best";

      # Fusão e pós-processamento com FFmpeg
      merge-output-format = "mp4/mkv";
      embed-metadata = true;
      embed-thumbnail = true;
      embed-subs = true;
      sub-langs = "all,-live_chat";

      # Formato do nome do arquivo salvo
      output = "%(title)s [%(id)s].%(ext)s";
    };
  };

  # Disponibiliza aria2 e ffmpeg no PATH para uso do yt-dlp e do usuário
  home.packages = with pkgs; [
    aria2
    ffmpeg
  ];
}
