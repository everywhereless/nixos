{ config, pkgs, lib, ... }:

{

  environment.systemPackages = with pkgs; [
 
    bat
    fzf
    btop
    blesh
    ripgrep

    zsh
    tmux
    atuin
    zoxide
    nushell
    starship
    zsh-powerlevel10k

    stow
    chezmoi

    uv
    go
    jre8
    nodejs_24
    python314
    python315
    python314Packages.tkinter

    nautilus
    # mininet
    # openvswitch

    appimage-run

    kew
    vlc
    # plex
    # jellyfin
    prismlauncher
    
  ];

  programs.bash = {
    enable = true;
    completion.enable = true;
  };
  
}
