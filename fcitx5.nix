{ pkgs, ... }:
{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        qt6Packages.fcitx5-unikey
      ];

      # Optional: declare the input method list here instead of clicking it together in the GUI
      settings.inputMethod = {
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "unikey";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "unikey";
      };
    };
  };

  # Optional: needs the catppuccin/nix NixOS module imported
  catppuccin.fcitx5.enable = true;
  # catppuccin.fcitx5.enableRounded = true;
}