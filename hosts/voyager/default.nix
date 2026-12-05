{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.hardware.nixosModules.lenovo-thinkpad-e14-amd
    inputs.hardware.nixosModules.common-pc-laptop
    inputs.hardware.nixosModules.common-pc-laptop-ssd

    ./hardware-configuration.nix
    ./certificates.nix

    ../common/global
    ../common/users/jhonatan
    ../common/optional/hyprland.nix # Window Manager
    ../common/optional/niri.nix # Window Manager (em teste — escolha no greeter)

    # ../common/optional/gnome.nix # Desktop Environment
    # ../common/optional/plasma.nix # Desktop Environment
    # ../common/optional/disable-nvidia.nix
    # ../common/optional/encrypted-root.nix

    ../common/optional/pipewire.nix
    ../common/optional/podman.nix
    ../common/optional/docker.nix
    ../common/optional/printing.nix
    ../common/optional/quietboot.nix
    ../common/optional/fingerprint.nix
    ../common/optional/bluetooth.nix
    ../common/optional/virtual-machine.nix
    ../common/optional/flatpak.nix
    ../common/optional/openvpn.nix
    ../common/optional/default-packages.nix
    ../common/optional/noctalia.nix
    ../common/optional/screen-recorder.nix
    ../common/optional/samba.nix
    # ../common/optional/tailscale.nix
    ../common/optional/netbird.nix
    # ../common/optional/winbox.nix // is not an ELF! This is a security risk
    ../common/optional/gaming.nix
    ../common/optional/qmk.nix
  ];

  networking = {
    hostName = "voyager";
    # domain = "univale.local";
  };

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    supportedFilesystems = [ "ntfs" ];
    binfmt.emulatedSystems = [
      "aarch64-linux"
      "i686-linux"
    ];
  };

  powerManagement.powertop.enable = true;
  # Impede que o Powertop coloque a placa Ethernet Realtek e o Wi-Fi MediaTek em suspensão
  systemd.services.powertop.postStart = ''
    echo "on" > /sys/bus/pci/devices/0000:01:00.0/power/control
    echo "on" > /sys/bus/pci/devices/0000:02:00.0/power/control
  '';

  programs = {
    dconf.enable = true;
    git.enable = true;
  };

  services.udisks2 = {
    enable = true;
    settings = {
      "mount_options.conf" = {
        defaults = {
          ntfs_defaults = "uid=$UID,gid=$GID,windows_names";
          ntfs_allow = "uid=$UID,gid=$GID,umask,dmask,fmask,locale,norecover,ignore_case,windows_names,compression,nocompression,nocache,sync,force";
          "ntfs:ntfs3_defaults" = "uid=$UID,gid=$GID,force";
          "ntfs:ntfs3_allow" = "uid=$UID,gid=$GID,umask,dmask,fmask,locale,norecover,ignore_case,windows_names,compression,nocompression,nocache,sync,force,discard,iocharset";
        };
      };
    };
  };

  # Lid settings
  services.logind.settings.Login = {
    HandlePowerKey = "hibernate";
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "lock";
    HandleLidSwitchDocked = "ignore";
    # extraConfig = ''
    #   # don’t shutdown when power button is short-pressed
    #   HandlePowerKey=ignore
    #   HandleLidSwitch=hibernate
    #   HandleLidSwitchDocked=ignore
    #   HandleLidSwitchExternalPower=ignore
    # '';
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.power-profiles-daemon.enable = true;

  # services.auto-cpufreq.enable = true;
  # services.auto-cpufreq.settings = {
  #   battery = {
  #     governor = "powersave";
  #     turbo = "never";
  #   };
  #   charger = {
  #     governor = "performance";
  #     "platform_profile" = "balanced";
  #     turbo = "auto";
  #   };
  # };

  system.stateVersion = "25.11";
}
