{ pkgs, config, inputs, lib, ... }:

{
  home.packages = with pkgs; [
    wl-clipboard
    cliphist
    grim
    slurp
    brightnessctl
    polkit_gnome
  ];

  # programs.niri.config = false;
 
  programs.niri.settings = {
    input = {
      keyboard.xkb.layout = "us";
      keyboard.numlock = true;
      touchpad.tap = true;
      touchpad.natural-scroll = true;
      mouse.natural-scroll = true;
    };

    outputs."eDP-1" = {
      mode = { width = 1920; height = 1080; refresh = 120.030; };
      scale = 2.0;
      position = { x = 0; y = 0; };
    };

    layout = {
      gaps = 16;
      center-focused-column = "never";
      preset-column-widths = [
        { proportion = 0.333; }
        { proportion = 0.5; }
        { proportion = 0.667; }
      ];
      default-column-width = { proportion = 0.5; };
      focus-ring = {
        width = 4;
        active.color = "#7fc8ff";
        inactive.color = "#505050";
      };
      border.enable = false;
    };
 
    screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";
/*
    spawn-at-startup = [
      { command = [ "dms" "run" ]; }
    ];
*/
    # Noctalia window rules (from docs)
    window-rules = [
      {
        geometry-corner-radius = {
          top-left = 20.0;
          top-right = 20.0;
          bottom-left = 20.0;
          bottom-right = 20.0;
        };
        clip-to-geometry = true;
      }
      # Float common dialogs
      {
        matches = [
          { app-id = "org.gnome.Calculator"; }
          { app-id = "pavucontrol"; }
          { app-id = "nm-connection-editor"; }
        ];
        open-floating = true;
      }
    ];

    # Noctalia layer rules — blurred overview wallpaper (Option 1)
    layer-rules = [
      {
        matches = [{ namespace = "^noctalia-overview.*"; }];
        place-within-backdrop = true;
      }
    ];

    debug = { 
      honor-xdg-activation-with-invalid-serial = {};
    };

    };
}
