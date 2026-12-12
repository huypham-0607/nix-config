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
      rebuild = "nixos-rebuild switch --flake ~/nix-config --sudo";
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Halzyonnn";
      email = "minhhuypham0607@gmail.com";
    };
    signing = {
      format = "ssh";
      key = "key::ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO8GXCUk/CGL/1oolj+gnQq4LT0M04UrxIJZdr9FrIIw minhhuypham0607@gmail.com";
      signByDefault = true;
    };
  };

  services.ssh-agent.enable = true;
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks."*".addKeysToAgent = "yes";
  };

}

