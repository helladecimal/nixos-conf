{ config, pkgs, inputs, ... }:

{
  
  home.username = "hecka";
  home.homeDirectory = "/home/hecka";
  home.stateVersion = "26.11";

  programs.niri = {
    enable = true;
    settings = {
      prefer-no-csd = true;
      spawn-at-startup = "noctalia";
    };
  };

}
