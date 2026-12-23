{ inputs, pkgs, ... }:

{
  imports = [ inputs.dms.homeModules.dank-material-shell ];

  programs.dank-material-shell = {
    enable = true;
    # Built against the shell's own nixpkgs, see flake.nix.
    package = inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.dms-shell;
    systemd.enable = true;

    # Written to ~/.config/dms/settings.json as a read-only file, so changes
    # made in the shell's settings UI do not persist; add them here instead.
    settings = {
      # hyprpaper draws the wallpaper.
      screenPreferences.wallpaper = [ ];
      # theme/volume.qml shows the volume OSD.
      osdVolumeEnabled = false;
    };
  };
}
