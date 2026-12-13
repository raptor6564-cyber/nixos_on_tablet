{ config, lib, pkgs, ... }:
let
  smbusinessDomain = "smbusiness.by";
  dnsmasqPort = 53053;
in
{
  networking.hostName = "mytablet"; # Define your hostname.
  # Pick only one of the below networking options.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager = {
    enable = true;  # Easiest to use and most distros use this by default.
    plugins = with pkgs; [ networkmanager-l2tp networkmanager-strongswan ];

    ensureProfiles = {
      environmentFiles = [ config.age.secrets.smbusiness-vpn-env.path ];
      profiles.smbusiness-l2tp = {
        connection = {
          # Use a separate UUID while testing alongside the existing profile.
          id = "SMBusiness L2TP\\\\IPSec";
          uuid = "0728b907-424c-4a6d-954b-c2d4a601b4a7";
          type = "vpn";
          autoconnect = false;
        };
        vpn = {
          service-type = "org.freedesktop.NetworkManager.l2tp";
          gateway = "$SMBUSINESS_VPN_GATEWAY";
          ipsec-enabled = "yes";
          machine-auth-type = "psk";
          ipsec-psk-flags = 0;
          user-auth-type = "password";
          user = "$SMBUSINESS_VPN_USER";
          password-flags = 0;
        };
        vpn-secrets = {
          ipsec-psk = "$SMBUSINESS_VPN_SECRETS_IPSEC_PSK";
          password = "$SMBUSINESS_VPN_SECRETS_PASSWORD";
        };
        ipv4 = {
          method = "auto";
          never-default = true;
          ignore-auto-routes = true;
          ignore-auto-dns = true;
          route1 = "$SMBUSINESS_IPV4_ROUTE1";
          route2 = "$SMBUSINESS_IPV4_ROUTE2";
        };
        ipv6 = {
          method = "disabled";
          addr-gen-mode = "$SMBUSINESS_IPV6_ADDR_GEN_MODE";
        };
      };
    };
  };

  services.resolved.dnsDelegates.smbusiness.Delegate = {
    DNS = "127.0.0.1:${toString dnsmasqPort}";
    Domains = "~${smbusinessDomain}";
    DefaultRoute = false;
  };

  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      bind-interfaces = true;
      listen-address = "127.0.0.1";
      port = dnsmasqPort;
      no-resolv = true;
      no-hosts = true;
      address = "/${smbusinessDomain}/93.125.121.153";
      local = "/${smbusinessDomain}/";
    };
  };

  age.secrets.smbusiness-vpn-env.file = ./secrets/smbusiness-vpn.env.age;

  services.strongswan.enable = true;
  services.xl2tpd.enable = true;
  services.strongswan.secrets = [ "ipsec.d/ipsec.nm-l2tp.secrets" ];
  # services.strongswan.secrets = [
  #   {
  #     name = "ipsec-nm-l2tp";
  #     path = "ipsec.nm-l2tp.secrets";
  #   }
  # ];
}
