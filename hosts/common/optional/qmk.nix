{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    qmk
    via
    vial
  ];

  hardware.keyboard.qmk.enable = true;

  services.udev.packages = with pkgs; [
    via
    vial
  ];

  # Regras de udev para Vial e WebHID (vial.rocks)
  services.udev.extraRules = ''
    # Suporte ao firmware Vial via número de série mágico
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"

    # Regra geral de hidraw para teclados customizados (QMK / VIA / Vial)
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"
  '';
}
