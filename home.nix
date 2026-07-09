{ config, pkgs, inputs, lib, ... }:

{

imports =
    [ 
      # ./nvf.nix
      # ./niri.nix
      # ./lazynvim.nix
      # inputs.dms.homeModules.niri
      # inputs.mangowc.hmModules.mango
      # inputs.noctalia.homeModules.default
      # inputs.nvf.homeManagerModules.default
      # inputs.niri.homeModules.niri.default
      # inputs.lazyvim.homeManagerModules.default
      # inputs.dms.homeModules.dank-material-shell
      # inputs.dms-plugin-registry.modules.default
      inputs.zen-browser.homeModules.twilight-official
      # inputs.ax-shell.homeManagerModules.default
      # inputs.home-manager.nixosModules.home-manager
      # inputs.caelestia-shell.homeManagerModules.default
    ];

/*
home.activation.dmsNiriFiles = lib.hm.dag.entryAfter ["writeBoundary"] ''
  mkdir -p $HOME/.config/niri/dms
  for f in binds alttab colors layout outputs wpblur cursor windowrules; do
    if [ ! -f "$HOME/.config/niri/dms/$f.kdl" ]; then
      touch "$HOME/.config/niri/dms/$f.kdl"
    fi
  done
'';
*/

/*
  home.file = {
    ".config/niri/dms/hm.kdl".text = "";
    ".config/niri/dms/alttab.kdl".text = "";
    ".config/niri/dms/binds.kdl".text = "";
    ".config/niri/dms/colors.kdl".text = "";
    ".config/niri/dms/cursor.kdl".text = "";
    ".config/niri/dms/layout.kdl".text = "";
    ".config/niri/dms/outputs.kdl".text = "";
    ".config/niri/dms/windowrules.kdl".text = "";
    ".config/niri/dms/wpblur.kdl".text = "";
  };
*/

  home.username = "dragonized";
  home.homeDirectory = "/home/dragonized";

  wayland.windowManager.hyprland = {
    enable = true;  
    settings = {
      "$mod" = "SUPER";
      exec-once = [ ];
      bind = [
        "$mod, W, exec, wofi --show drun"
        "$mod, RETURN, exec, kitty"
        "$mod, Q, killactive"
        "$mod, R, exec, rofi -show drun"
        "$mod, F, fullscreen"
        "$mod, TAB, cyclenext"
        "$mod SHIFT, TAB, cyclenext, prev"
      ];
    };
  };

  programs.zsh = {
    enable = true;
    plugins = [
        {
          name = "powerlevel10k";
          src = pkgs.zsh-powerlevel10k;
          file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
        }
	/*
        {
          name = "powerlevel10k-config";
          src = ./p10k-config;
          file = "p10k.zsh";
        }
	*/
    ];
    zplug = {
      enable = true;
      plugins = [
      	{ name = "zdharma-continuum/fast-syntax-highlighting"; } 
      	{ name = "zsh-users/zsh-syntax-highlighting"; }  
      	{ name = "marlonrichert/zsh-autocomplete"; } 
      	{ name = "zsh-users/zsh-autosuggestions"; }
      ];
    };
    initContent = ''
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
    '';
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;  
  };

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      auto_sync = true;
      sync_frequency = "5m";
      sync_address = "https://api.atuin.sh";
      search_mode = "fuzzy";
    };
  };
/*
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    # Configuration written to ~/.config/starship.toml
    settings = {

    };
  };
*/
/*
  services.swaync.enable = true;
  services.swaync.settings = {
    # Example settings:
    positionX = "right";
    positionY = "top";
    control-center-button-text = "Clear All";
    control-center-enabled = true;
    css-priority = "application"; 
  };
*/
  programs.kitty = {
    enable = true;
    font = {
      name = "Iosevka NF Heavy";
      size = 12;
    };
    settings = {
      confirm_os_window_close = 0;
      dynamic_background_opacity = true;
      enable_audio_bell = false;
      window_padding_width = 10;
      background_opacity = "0.1";
      background_blur = 1;
      bold_font = "Iosevka NF Heavy";
      italic_font = "Iosevka NF Heavy";
      bold_italic_font = "Iosevka NF Heavy";   
    };
  };
/*
  services.hyprpaper = {
  	enable = true;
    settings = {
      preload = [
      	"/home/dragonized/Pictures/Wallpapers/959309.png"
      ];
      wallpaper = [
      	"HDMI-A-1,/home/dragonized/Pictures/Wallpapers/959309.png"
      ];
    };
  };
*/
/*
  wayland.windowManager.mango = { 
    enable = true;
  };
*/

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };

/*
  programs.dank-material-shell = { 
    enable = true;
    enableSystemMonitoring = true;
    dgop.package = inputs.dgop.packages.${pkgs.system}.default;
    systemd = {
      enable = true;
      restartIfChanged = true;

    };
    niri = {
      enableSpawn = false;
      # enableKeybinds = true;
      includes = {
        enable = true;
        override = true;
        originalFileName = "hm";
        filesToInclude = [
          "alttab"
          "binds"
          "colors"
          "cursor"
          "layout"
          "outputs"
          "windowrules"
          "wpblur"
        ];
      }; 
      enableKeybinds = false;
    };
    enableVPN = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableCalendarEvents = true;
    enableClipboardPaste = true;

    plugins = {
      dankBatteryAlerts.enable = true;
      dockerManager.enable = true;
      mediaPlayer = {
        enable = true;
        settings = {
          preferredSource = "spotify";
        };
      };
    };

    settings = {
      theme = "dark";
      dynamicTheming = true;
      # Add any other settings here
    };
  };
*/
/*
  programs.caelestia = {
    enable = true;
    # with-cli
    systemd = {
      enable = false; # if you prefer starting from your compositor
      target = "graphical-session.target";
      environment = [];
    };
    settings = {
      bar.status = {
        showBattery = false;
      };
      paths.wallpaperDir = "~/Pictures/Wallpapers";
    };
    cli = {
      enable = true; # Also add caelestia-cli to path
      settings = {
        theme.enableGtk = false;
      };
    };
  };
*/
/*
  programs.niri = {
    enable = true;
  };
*/

  services.ssh-agent.enable = true;

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        addKeysToAgent = "yes";
      };
    };
  };

  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = {
        userName = "everywhereless";
        userEmail = "everywhereless@gmail.com";
      };

      init = {
        defaultBranch = "master";
      };
      safe = {
        directory = [ "/etc/nixos" ];
      };
    };
  };
  
  home.stateVersion = "26.11";
}
