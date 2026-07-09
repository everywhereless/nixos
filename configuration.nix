# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./documentations
      inputs.dms-plugin-registry.nixosModules.default

    ];

  # hardware.enableRedistributableFirmware = true;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # boot.initrd.kernelModules = [ "i915" ];

  networking.hostName = "dragonized"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  hardware.graphics.enable = true;
  # hardware.graphics.enable32Bit = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true; 


  services.power-profiles-daemon.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  # services.xserver.enable = true;
  # services.xserver.videoDriver = [ "modsetting" ]; 

  services.xserver.enable = false;
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.thyx.enable = true;
  services.displayManager.sddm.settings = {
    Theme = {
      CursorTheme = "Bibata-Modern-Ice";
      CursorSize = "20";
    };
  };

  services.desktopManager.plasma6.enable = false;
  services.displayManager.sddm.wayland.enable = true;

  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "startplasma-x11";
  services.xrdp.openFirewall = true;

  # Enable the KDE Plasma Desktop Environment.
  # services.displayManager.sddm.enable = true;
  # services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.dragonized = {
    isNormalUser = true;
    description = "Dragonized";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
    # kdePackages.kate
    # thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = false;

  programs.niri.enable = true;

  /*
  programs.niri = {
    enable = true;
    settings =
      cursor = {
        theme = "material-cursors";
        size = 24;
      };
  };
  */

  # programs.mango.enable = true;

  # programs.steam.enable = true;
  
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [

    helix
    neovim

    kitty

    curl
    wget

    bibata-cursors

    # inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".twilight-official
    # inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

  ];

  environment.sessionVariables = {
    XCURSOR_THEME = "bibata-cursors";
    XCURSOR_SIZE = "19";
  };

  /*
  programs.nix-ld = { 
    enable = true;
    libraries = with pkgs; [
      gmp
      # stdenv.cc.cc
    ];
  };
  */

  nixpkgs.overlays = [ inputs.niri.overlays.niri ];
  programs.niri.package = pkgs.niri-unstable;

  fonts.packages = with pkgs; [ nerd-fonts.iosevka nerd-fonts.jetbrains-mono ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  environment.variables = {
  };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    # ports = [ 22 ];
    settings = {
      PasswordAuthentication = true;
      # AllowUsers = ; 
      # UseDns = true;
      # X11Forwarding = false;
      PermitRootLogin = "no";
    };
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true; 
  };

  programs.dms-shell = {
    enable = true;
    quickshell.package = inputs.quickshell.packages.${pkgs.stdenv.hostPlatform.system}.quickshell;

    systemd = {
      enable = true;
      restartIfChanged = true;
    };

    plugins = {
      
    };

    enableSystemMonitoring = true;
    enableVPN = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableCalendarEvents = true;
    enableClipboardPaste = true;
  };


  services.flatpak.enable = true;
    services.flatpak.packages = [
    { appId = "org.vinegarhq.Sober"; origin = "flathub";  }
  ];

  virtualisation.waydroid.enable = true;
  # virtualisation.vswitch.enable = true;
  # virtualisation.docker.enable = true;

  # systemd.user.services.niri-flake-polkit.enable = false;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.11"; # Did you read the comment?

}
