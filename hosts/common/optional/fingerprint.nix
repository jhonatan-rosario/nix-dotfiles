{...}: {
  services.fprintd = {
    enable = true;
    # tod.enable = true;
    # tod.driver = pkgs.libfprint-2-tod1-goodix-550a;
  };

  # Tanto o noctalia-pam-helper (tela de bloqueio) quanto o greetd/noctalia-greeter
  # (via `substack login`) autenticam pelo serviço PAM `login`. Como o PAM é
  # serializado, o `pam_fprintd.so` antes do `pam_unix.so` bloqueia o login por
  # senha aguardando o leitor biométrico (e na tela de bloqueio do Noctalia isso
  # conflita com o leitor já gerenciado diretamente via D-Bus pelo próprio shell).
  # Mantém a digital ativa para `sudo`, `polkit-1` e na tela de bloqueio via D-Bus.
  security.pam.services.login.fprintAuth = false;

  environment.persistence = {
    "/persist".directories = [
      "/var/lib/fprint"
    ];
  };
}
