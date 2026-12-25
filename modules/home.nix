{ config, pkgs, ... }: {
  home = {
    username = "halzyonnn";
    homeDirectory = "/home/halzyonnn";
    stateVersion = "25.11";

    packages = with pkgs; [
      # C++
      gcc
      gdb
      clang-tools
      cmake
      gnumake

      # Python
      python3
      uv
      ruff

      # Nix
      nixd
      nixfmt
    ];
  };

  programs.fish = {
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
      signByDefault = false;
    };
  };

  services.ssh-agent.enable = true;
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".AddKeysToAgent = "yes";
  };

  catppuccin = {
    flavor = "mocha"; # default
    accent = "mauve"; # default
    vscode.profiles.default = {
      enable = true;
      icons.enable = true;
    };
  };

  programs.vscode = {
    enable = true;

    # Disable automatic updates for extensions
    mutableExtensionsDir = false;
    profiles.default.enableExtensionUpdateCheck = false;

    profiles.default.extensions = with pkgs.vscode-extensions; [
      # C++
      llvm-vs-code-extensions.vscode-clangd
      vadimcn.vscode-lldb
      ms-vscode.cmake-tools
      divyanshuagrawal.competitive-programming-helper

      # Python / ML
      ms-python.python
      ms-python.vscode-pylance
      ms-toolsai.jupyter
      charliermarsh.ruff

      # Nix
      jnoortheen.nix-ide
      mkhl.direnv

      # Git
      eamodio.gitlens
      mhutchie.git-graph

      # Dev tools
      mkhl.direnv

      # Misc
      formulahendry.code-runner
      anthropic.claude-code
    ];
    profiles.default.userSettings = {

    };
  };

}
