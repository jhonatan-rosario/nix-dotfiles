{
  programs.imv = {
    enable = true;
    settings = {
      binds = {
        "<Ctrl+c>" = "exec wl-copy < \"$imv_current_file\"";
      };
    };
  };

  xdg.mimeApps = {
    associations.added = {
      "image/jpeg" = "imv.desktop";
      "image/jpg" = "imv.desktop";
      "image/png" = "imv.desktop";
      "image/svg" = "imv.desktop";
    };
    defaultApplications = {
      "image/jpeg" = "imv.desktop";
      "image/jpg" = "imv.desktop";
      "image/png" = "imv.desktop";
      "image/svg" = "imv.desktop";
    };
  };
}
