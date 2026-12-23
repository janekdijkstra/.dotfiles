{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../common/configuration.nix
  ];

  networking.hostName = "laptop";

  boot.initrd.luks.devices."luks-05e657a3-ff8c-4cc6-a405-3c8f7e535495".device = "/dev/disk/by-uuid/05e657a3-ff8c-4cc6-a405-3c8f7e535495";


  # Used by the brightness key bindings in hyprland.nix.
  environment.systemPackages = [ pkgs.brightnessctl ];
}
