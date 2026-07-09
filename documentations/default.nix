{ config, pkgs, lib, ... }:

{

  environment.systemPackages = with pkgs; [
 
    bat
    fzf
    btop
    ripgrep

    zsh
    tmux
    atuin
    zoxide
    nushell
    zsh-powerlevel10k

    stow
    chezmoi

    uv
    go
    
  ];

  programs.bash = {
    enable = true;
    completion.enable = true;
  };
  
}
