{ config, pkgs, ... }:

{

programs.waybar = {
  enable = true;
  systemd.enable = true;
  settings = {
    main = {
    };
  };
};

}
