{
  lib,
  config,
  ...
}:
let
  inherit (lib) mkIf;
  packageNames = map (p: p.pname or p.name or null) config.home.packages;
  hasPackage = name: lib.any (x: x == name) packageNames;
  hasRipgrep = hasPackage "ripgrep";
  hasEza = hasPackage "eza";
  hasBat = hasPackage "bat";
  # hasBtop = hasPackage "btop";
  hasBtm = hasPackage "bottom";
  hasNeovim = config.programs.neovim.enable;
  hasNeomutt = config.programs.neomutt.enable;
  hasZoxide = config.programs.zoxide.enable;
  hasZed = hasPackage config.programs.zed-editor.enable;
in
{

  home.persistence = {
    "/persist".directories = [
      ".local/share/fish"
      ".cache/fish"
    ];
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fish =
    let
      flakePath = "~/nix";
    in
    {
      enable = true;
      shellAbbrs = rec {
        jqless = "jq -C | less -r";

        n = "nix";
        nd = "nix develop -c $SHELL ${flakePath}";
        ns = "nix shell";
        nsn = "nix shell nixpkgs#";
        nb = "nix build";
        nbn = "nix build nixpkgs#";
        nf = "nix flake";

        nr = "sudo nixos-rebuild --flake ${flakePath}";
        nrs = "sudo nixos-rebuild --flake ${flakePath} switch";
        # snr = "sudo nixos-rebuild --flake ${flakePath}";
        # snrs = "sudo nixos-rebuild --flake ${flakePath} switch";
        hm = "home-manager --flake ${flakePath}";
        hms = "home-manager --flake ${flakePath} switch";

        vim = mkIf hasNeovim "nvim";
        vi = vim;
        v = vim;

        mutt = mkIf hasNeomutt "neomutt";
        m = mutt;

        ytdl = "yt-dlp";
        ytdla = "yt-dlp -x --audio-format mp3";
      };
      shellAliases = {
        # Clear screen and scrollback
        cls = "printf '\\033[2J\\033[3J\\033[1;1H'";
        flutterShell = "nix develop -c $SHELL ${flakePath}";
        ls = mkIf hasEza "eza";
        cat = mkIf hasBat "bat";
        top = mkIf hasBtm "btm";
        grep = mkIf hasRipgrep "rg";
        htop = "top";
        cd = mkIf hasZoxide "z";
        zed = mkIf hasZed "zed";
      };
      functions = {
        # Disable greeting
        fish_greeting = "";
        ssh = {
          wraps = "ssh";
          body = "TERM=xterm-256color command ssh $argv";
        };
        # Grep using ripgrep and pass to nvim
        # nvimrg = mkIf (hasNeovim && hasRipgrep) "nvim -q (rg --vimgrep $argv | psub)";
        # Merge history when pressing up
        # up-or-search = lib.readFile ./up-or-search.fish;
        # Check stuff in PATH
        # nix-inspect = /* fish */ ''
        #   set -s PATH | grep "PATH\[.*/nix/store" | cut -d '|' -f2 |  grep -v -e "-man" -e "-terminfo" | perl -pe 's:^/nix/store/\w{32}-([^/]*)/bin$:\1:' | sort | uniq
        # '';
      };
      interactiveShellInit = /* fish */ ''
        # Open command buffer in vim when alt+e is pressed
        # bind \ee edit_command_buffer

        # Use vim bindings and cursors
        # fish_vi_key_bindings
        # set fish_cursor_default     block      blink
        # set fish_cursor_insert      line       blink
        # set fish_cursor_replace_one underscore blink
        # set fish_cursor_visual      block

        # Use terminal colors
        set -x fish_color_autosuggestion      brblack
        set -x fish_color_cancel              -r
        set -x fish_color_command             brgreen
        set -x fish_color_comment             brmagenta
        set -x fish_color_cwd                 green
        set -x fish_color_cwd_root            red
        set -x fish_color_end                 brmagenta
        set -x fish_color_error               brred
        set -x fish_color_escape              brcyan
        set -x fish_color_history_current     --bold
        set -x fish_color_host                normal
        set -x fish_color_host_remote         yellow
        set -x fish_color_match               --background=brblue
        set -x fish_color_normal              normal
        set -x fish_color_operator            cyan
        set -x fish_color_param               brblue
        set -x fish_color_quote               yellow
        set -x fish_color_redirection         bryellow
        set -x fish_color_search_match        'bryellow' '--background=brblack'
        set -x fish_color_selection           'white' '--bold' '--background=brblack'
        set -x fish_color_status              red
        set -x fish_color_user                brgreen
        set -x fish_color_valid_path          --underline
        set -x fish_pager_color_completion    normal
        set -x fish_pager_color_description   yellow
        set -x fish_pager_color_prefix        'white' '--bold' '--underline'
        set -x fish_pager_color_progress      'brwhite' '--background=cyan'
      '';
    };
}
