{ config, pkgs, inputs, ... }:

{
  
  imports = [ inputs.umbriel.homeModules.default ];

  home.username = "hecka";
  home.homeDirectory = "/home/hecka";
  home.stateVersion = "26.11";

  programs.umbriel = {
    enable = true;
    settings = {
      general.autostart = [ "noctalia" ];

      keybinds = {

      };
    };
  };
  
}
