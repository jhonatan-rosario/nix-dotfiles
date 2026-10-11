{ pkgs, ... }:
{
  programs.superfile = {
    enable = true;
  };

  programs.fish.functions = {
    spf = ''
      set -l spf_last_dir "$HOME/.local/state/superfile/lastdir"
      command superfile $argv
      if test -f "$spf_last_dir"
        set -l last_dir (cat "$spf_last_dir")
        if test -d "$last_dir"
          cd "$last_dir"
        end
        rm -f -- "$spf_last_dir"
      end
    '';
  };

  home.persistence."/persist" = {
    directories = [
      ".config/superfile"
      ".local/share/superfile"
      ".local/state/superfile"
    ];
  };
}
