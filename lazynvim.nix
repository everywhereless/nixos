{ config, pkgs, ... }:

{

  programs.lazyvim = {
    enable = true;

    extras = {
      lang.nix.enable = true;
      lang.typescript = {
        enable = true;
      };
      lang.python = {
        enable = true;
      };
    };
    extraPackages = with pkgs; [
      nixd       # Nix LSP
      alejandra  # Nix formatter
    ];
  };

}
