{ ... }: 
{
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Fix issue on halzyonnn-pc where S3 Suspend-to-RAM (deep) hangs the board - Swap to s2idle 
  # Might make this an exclusive option on just halzyonnn-pc instead of included in default.nix 
  boot.kernelParams = [ "mem_sleep_default=s2idle" ];
}
