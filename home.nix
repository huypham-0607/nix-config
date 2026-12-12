{ config, pkgs, ... }: {
  home = {
    username = "halzyonnn";
    homeDirectory = "/home/halzyonnn";
    stateVersion = "25.11";
    
    packages = with pkgs; [

    ];
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      rebuild = "nixos-rebuild switch --flake ./ --sudo";
    };
  };

}

