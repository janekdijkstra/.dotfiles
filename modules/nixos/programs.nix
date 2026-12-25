{ pkgs, inputs, ... }:

{
  imports = [
    ./1password.nix
    ./docker.nix
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable Nautilus audio/video properties outside GNOME.
  nixpkgs.overlays = [
    (final: prev: {
      nautilus = prev.nautilus.overrideAttrs (nprev: {
        buildInputs = nprev.buildInputs ++ (with final.gst_all_1; [
          gst-plugins-good
          gst-plugins-bad
        ]);
      });
    })
  ];

  # Trash, network filesystems, and removable drives for Nautilus.
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Battery, power profiles, and user info for the Dux shell.
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  services.accounts-daemon.enable = true;

  # Dux Calendar stores account logins in the keyring.
  services.gnome.gnome-keyring.enable = true;

  # Open folders in Dux Files.
  xdg.mime.defaultApplications."inode/directory" = "dev.duxlabs.files.desktop";

  # Make HEIC thumbnailers available to Nautilus.
  environment.pathsToLink = [ "share/thumbnailers" ];

  programs = {
    hyprland = {
      enable = true;
      xwayland.enable = true;
    };
    thunderbird.enable = true;
    firefox.enable = true;
    direnv.enable = true;
  };

  environment.systemPackages = with pkgs; [
    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
    (inputs.anycubic-slicer-next.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      # The upstream FHS environment omits a library needed by the vendor binary.
      buildFHSEnv = args: pkgs.buildFHSEnv (args // {
        targetPkgs = p: args.targetPkgs p ++ [ p.libtiff ];
      });
    })
    kitty
    vim
    wget
    curl
    nautilus
    libheif
    libheif.out

    # Installed system-wide for its polkit policy ("Retry as administrator").
    inputs.dux-files.packages.${pkgs.stdenv.hostPlatform.system}.dux-files

    libreoffice
    hunspell
    hunspellDicts.de_DE
    hunspellDicts.en_US

    ausweisapp
    claude-code
    gh
    numbat
    nodejs # needed for webstorm
    jdk17 # needed for intellij
  ];
}
