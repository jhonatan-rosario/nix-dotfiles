{ pkgs, ... }:
{
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = true;
        swtpm.enable = true;
      };
    };
    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true; # enable copy and paste between host and guest

  environment.systemPackages = with pkgs; [
    virt-viewer
    spice-gtk
    virtio-win
    quickemu
    quickgui
    freerdp
  ];

  environment.persistence."/persist" = {
    directories = [
      "/var/lib/libvirt"
      "/var/lib/swtpm-localca"
    ];
  };
}

