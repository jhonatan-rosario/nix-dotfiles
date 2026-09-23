{
  config,
  ...
}:
{
  sops.secrets.netbird-key = { };

  services.netbird = {
    enable = true;
    useRoutingFeatures = "both";
    clients.default = {
      login = {
        enable = true;
        setupKeyFile = config.sops.secrets.netbird-key.path;
      };
    };
  };

  environment.persistence."/persist" = {
    directories = [
      "/var/lib/netbird"
    ];
  };
}
