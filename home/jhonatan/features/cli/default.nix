{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  herdr = inputs.herdr.packages.${system}.default;
  tuios = inputs.tuios.packages.${system}.default;
in
{
  imports = [
    ./ssh.nix
    ./fish.nix
    ./nh.nix
    ./git.nix
    ./distrobox.nix
    ./rclone.nix
    ./micro.nix
    ./helix.nix
    ./zoxide.nix
    ./fzf.nix
    ./gpg.nix
    ./atuin.nix
    ./yt-dlp.nix
    ./superfile.nix
    ./posting.nix
    # ./nix-alien.nix
    # ./direnv.nix
    # ./gh.nix
    # ./jujutsu.nix
    # ./lyrics.nix
    # ./carapace.nix
    # ./nix-index.nix
    # ./pfetch.nix
    # ./xpo.nix
    # ./jira.nix
  ];
  home.packages = with pkgs; [
    comma # Install and run programs by sticking a , before them
    #distrobox # Nice escape hatch, integrates docker images with my environment

    wget # Download files from the internet

    bc # Calculator
    bottom # System viewer / Better htop
    ncdu # TUI disk usage
    eza # Better ls
    ripgrep # Better grep
    fd # Better find
    httpie # Better curl
    diffsitter # Better diff
    bat # Better cat
    btop # Better htop
    jq # JSON pretty printer and manipulator
    # trekscii # Cute startrek cli printerc
    timer # To help with my ADHD paralysis
    nixd # Nix LSP
    nixfmt # Nix formatter
    nvd # Differ
    nix-diff # Differ, more detailed
    nix-output-monitor
    zip
    unzip
    github-cli

    fastfetch
    bitwarden-cli

    wf-recorder # screen record
    cmatrix # Matrix rain
    dig # DNS Tools
    traceroute # Tracks the routue by packets over an IP network

    herdr # Better Tmux - Terminal workspace manager for AI coding agents
    # ponytail: package-only install; add declarative ~/.config/tuios/config.toml when custom keybinds/hosts are needed
    tuios # Terminal UI Operating System (https://tuios.dev)
    resterm # Terminal-based REST client
  ];

  home.persistence."/persist" = {
    directories = [
      ".config/herdr"
      ".local/state/herdr"
      ".config/tuios"
      ".local/state/tuios"
    ];
  };
}
