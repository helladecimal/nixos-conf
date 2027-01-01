{ config, pkgs, inputs, ... }:

{
  
  home.username = "hecka";
  home.homeDirectory = "/home/hecka";
  home.stateVersion = "26.11";
  
  programs.zsh = {
  enable = true;

  initExtra = "fastfetch";

  shellAliases = {
     la = "ls -la";
     ".." = "cd ..";
     vim = "nvim";
     cat = "bat";
  };
  };
  programs.niri = {
    enable = true;

    config = "../niri/config.kdl";
    /*
    settings = {
      spawn-at-startup = [ 
        { argv = ["noctalia"]; }
	{ argv = ["alacritty"]; }
      ];
      prefer-no-csd = true;
    };
    */
  };

}
