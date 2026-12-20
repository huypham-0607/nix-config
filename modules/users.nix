{ pkgs, ... }:
{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.halzyonnn = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "Halzyonnn";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [ ];
  };
}
