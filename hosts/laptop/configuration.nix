{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../common/configuration.nix
  ];

  networking.hostName = "laptop";

  # If the installer set up disk encryption, copy the boot.initrd.luks lines
  # from /etc/nixos/configuration.nix here.

  # Used by the brightness key bindings in hyprland.nix.
  environment.systemPackages = [ pkgs.brightnessctl ];
}
