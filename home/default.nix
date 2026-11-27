{ config, lib, pkgs, unstable, ... }:
{
  home.stateVersion = "26.05";
  home.sessionVariables = {
    PGUSER = "postgres";
    # PGHOST = "";
  };

  home.packages = with pkgs; [
    # (nerdfonts.override { fonts = [ "JetBrainsMono" ]; })
    fuzzel
    wvkbd
    atool
    httpie
    blink-qt
    virt-viewer
    virt-manager
    pavucontrol
    rustdesk
    drawing
    rclone
    libreoffice
    nautilus
    networkmanagerapplet # Provides nm-connection-editor for the application launcher.
    unstable.handy
    wtype # Handy uses it to paste transcriptions on Wayland.
    nmap
    unstable.codex
    bubblewrap
  ];

  # .pgpass
  home.activation.createPgpass = ''
    install -m 0600 /dev/null ~/.pgpass

    cat > ~/.pgpass << 'PGPASS_EOF'
    192.168.0.169:*:*:*:3AzlmH0ckNoI
    192.168.0.170:*:*:*:3AzlmH0ckNoI
    192.168.0.141:*:*:*:56*2b1TvYal%z
    *:*:*:*:password
    PGPASS_EOF

    chmod 0600 ~/.pgpass
  '';

  imports = [
    ./fish.nix
    ./nvim.nix
    ./niri/niri.nix
    ./tmux/tmux.nix
    ./waybar/waybar.nix
    ./wvkbd.nix
    ./fuzzel/fuzzel.nix
    ./yazi.nix
    ./accounts.nix
    ./google-drive.nix
    ./yandex-disk.nix
  ];

  xdg = {
    enable = true;
    userDirs.enable = true;
    userDirs.createDirectories = true;
    desktopEntries = {
      virt-viewer = {
        name = "Virt-Viewer";
        exec = "virt-viewer -c qemu+ssh://koshchei@192.168.0.133/system";
        type = "Application";
        terminal = false;
        mimeType = [
          "x-scheme-handler/spice"
          "x-scheme-handler/spice+unix"
          "x-scheme-handler/spice+tls"
          "application/x-virt-viewer"
        ];
        startupNotify = true;
        categories = [
          "GNOME"
          "GTK"
          "Network"
          "RemoteAccess"
        ];
        icon = "virt-viewer";
        actions = {
          "new-window" = {
            exec = "virt-viewer -c qemu+ssh://koshchei@192.168.0.133/system";
            name = "New Window";
          };
        };
      };

      "blink-qt" = { # Создайте запись для своего приложения
        name = "blink-qt";
        exec = "${pkgs.blink-qt}/bin/blink";
        terminal = false;
        type = "Application";
        categories = [ "Utility" ];
        icon = "${pkgs.blink-qt}/share/blink/icons/blink.png";
        mimeType = [ "message/sip" ];
        # Другие параметры по необходимости
      };
      "rustdesk" = {
        name = "RustDesk";
        genericName = "Remote Desktop";
        exec = "env -u WAYLAND_DISPLAY rustdesk %u";
        icon = "rustdesk";
        terminal = false;
        categories = [ "Network" ];
        mimeType = [ "x-scheme-handler/rustdesk" ];
        settings = {
          # Дадатковы параметр, які паведамляе сістэме, што праграма не падтрымлівае Wayland натыўна
          StartupWMClass = "rustdesk";
        };
        comment = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
        type = "Application";
      };
    };
  };

  services.awww.enable = true;
  services.network-manager-applet.enable = true;
  services.polkit-gnome.enable = true;
  xsession.preferStatusNotifierItems = true;

  programs = {
    dbeaver = {
      enable = true;
      dataSourcesSettings = {
        connections = {
          postgresql-support = {
            configuration = {
              database = "postgres";
              host = "192.168.0.169";
              port = "5432";
              auth-model = "postgres_pgpass";
              user = "postgres";
              provider-properties = {
                "@dbeaver-show-non-default-db@" = true;
              };
            };
            driver = "postgres-jdbc";
            name = "PostgreSQL Support";
            provider = "postgresql";
            save-password = true;
            show-system-objects = true;
          };
          postgresql-develop = {
            configuration = {
              database = "postgres";
              host = "192.168.0.170";
              port = "5432";
              auth-model = "postgres_pgpass";
              user = "postgres";
              provider-properties = {
                "@dbeaver-show-non-default-db@" = true;
              };
            };
            driver = "postgres-jdbc";
            name = "PostgreSQL Develop";
            provider = "postgresql";
            save-password = true;
            show-system-objects = true;
          };
          postgresql-office = {
            configuration = {
              database = "postgres";
              host = "192.168.0.141";
              port = "5432";
              auth-model = "postgres_pgpass";
              user = "postgres";
              provider-properties = {
                "@dbeaver-show-non-default-db@" = true;
              };
            };
            driver = "postgres-jdbc";
            name = "PostgreSQL Office";
            provider = "postgresql";
            save-password = true;
            show-system-objects = true;
          };
        };
        folders = { };
      };
    };
    obsidian = {
      enable = true;
      cli.enable = true;
      defaultSettings = {
        app = {
          vimMode = true;
        };
      };
    };

    thunderbird = {
      enable = true;
      profiles = {
        default = {
          isDefault = true;
          settings = {
            "mail.spellcheck.inline" = true;
            "general.smoothScroll" = true;
          };
        };
      };
    };

    firefox = {
      enable = true;
      policies = {
        Preferences = {
          "dom.w3c_touch_events.enabled" = {
            Value = 1;
            Status = "locked";
          };
        };
      };
    };

    keepassxc = {
      enable = true;
      package = unstable.keepassxc;
    };
  };
}
