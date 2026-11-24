{ config, ... }:
{

  sops.secrets.wireless-env = { };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      8081 # React Native & Expo Metro Bundler
      19000 # Expo Dev Server
      19001 # Expo Metro
      19002 # Expo DevTools
      8080 # Servidores Web locais
      3000 # Node / React / Next.js
      3001 # Node / React / Next.js
      3002 # Node / React / Next.js
      5173 # Vite
    ];
  };

  # Enable networking
  networking.networkmanager = {
    enable = true;
    wifi.powersave = false;
    # unmanaged = [ "wlp0s20f3" ];
    ensureProfiles = {
      environmentFiles = [ config.sops.secrets.wireless-env.path ];
      profiles = {
        CLARO_2DFE61_5G = {
          connection = {
            id = "CLARO_2DFE61_5G";
            interface-name = "wlp2s0";
            type = "wifi";
            uuid = "7ab65817-7bc8-4a3e-9ebb-4c8ea2977548";
          };
          ipv4 = {
            method = "auto";
          };
          ipv6 = {
            addr-gen-mode = "default";
            method = "auto";
          };
          proxy = { };
          wifi = {
            mode = "infrastructure";
            ssid = "CLARO_2DFE61_5G";
          };
          wifi-security = {
            auth-alg = "open";
            key-mgmt = "wpa-psk";
            psk = "$HOME_WIFI_PASSWORD";
          };
        };
        CLARO_2DFE61 = {
          connection = {
            id = "CLARO_2DFE61";
            interface-name = "wlp2s0";
            type = "wifi";
            uuid = "7ab65817-7bc8-4a3e-9ebb-4c8ea2977548";
          };
          ipv4 = {
            method = "auto";
          };
          ipv6 = {
            addr-gen-mode = "default";
            method = "auto";
          };
          proxy = { };
          wifi = {
            mode = "infrastructure";
            ssid = "CLARO_2DFE61";
          };
          wifi-security = {
            auth-alg = "open";
            key-mgmt = "wpa-psk";
            psk = "$HOME_WIFI_PASSWORD";
          };
        };
        "UNIVALE - TI" = {
          connection = {
            id = "UNIVALE - TI";
            interface-name = "wlp2s0";
            type = "wifi";
            uuid = "cf09a480-7621-4605-a0a1-2fa89d12cf8e";
            autoconnect = "false";
          };
          ipv4 = {
            method = "auto";
            dns-search = "univale.local";
          };
          ipv6 = {
            addr-gen-mode = "default";
            method = "auto";
          };
          proxy = { };
          wifi = {
            mode = "infrastructure";
            ssid = "UNIVALE - TI";
            powersave = "2";
          };
          wifi-security = {
            auth-alg = "open";
            key-mgmt = "wpa-psk";
            psk = "$WORK_WIFI_PASSWORD";
          };
        };
        "UNIVALE - TI - 5G" = {
          connection = {
            id = "UNIVALE - TI - 5G";
            interface-name = "wlp2s0";
            type = "wifi";
            uuid = "94aa6f85-7fe0-4101-82c7-18b18a2ec03e";
            autoconnect-priority = "100";
          };
          ipv4 = {
            method = "auto";
            dns-search = "univale.local";
          };
          ipv6 = {
            addr-gen-mode = "default";
            method = "auto";
          };
          proxy = { };
          wifi = {
            mode = "infrastructure";
            ssid = "UNIVALE - TI - 5G";
            powersave = "2";
          };
          wifi-security = {
            auth-alg = "open";
            key-mgmt = "wpa-psk";
            psk = "$WORK_WIFI_PASSWORD";
          };
        };
        "Z Fold7 de Jhonatan" = {
          connection = {
            id = "Z Fold7 de Jhonatan";
            interface-name = "wlp2s0";
            type = "wifi";
            uuid = "f3b66191-2f3c-494d-b7b1-310485101e03";
          };
          ipv4 = {
            method = "auto";
          };
          ipv6 = {
            addr-gen-mode = "default";
            method = "auto";
          };
          proxy = { };
          wifi = {
            mode = "infrastructure";
            ssid = "Z Fold7 de Jhonatan";
          };
          wifi-security = {
            key-mgmt = "sae";
            psk = "$MY_PHONE_WIFI_PASSWORD";
          };
        };
      };
    };
  };
}
