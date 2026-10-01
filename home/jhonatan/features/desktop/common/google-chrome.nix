{
  pkgs,
  ...
}:
{
  # Set as default browser
  # xdg.mimeApps = {
  #   associations.added = {
  #     "text/html" = "google-chrome.desktop";
  #     "x-scheme-handler/http" = "google-chrome.desktop";
  #     "x-scheme-handler/https" = "google-chrome.desktop";
  #     "x-scheme-handler/about" = "google-chrome.desktop";
  #   };
  #   defaultApplications = {
  #     "text/html" = "google-chrome.desktop";
  #     "x-scheme-handler/http" = "google-chrome.desktop";
  #     "x-scheme-handler/https" = "google-chrome.desktop";
  #     "x-scheme-handler/about" = "google-chrome.desktop";
  #   };
  # };

  home.packages = [
    pkgs.google-chrome
  ];

  home.persistence."/persist".directories = [
    ".config/google-chrome"
  ];
}
