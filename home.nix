{ config, pkgs, inputs, ... }:

{
  
  home.username = "hecka";
  home.homeDirectory = "/home/hecka";
  home.stateVersion = "26.11";

  programs.niri = {
    enable = true;
    settings = {
      spawn-at-startup = [ "noctalia" "alacritty" ];
      prefer-no-csd = true;
    };
  };

}
