{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../common/configuration.nix
  ];

  networking.hostName = "nixos";

  # 1 TB NVMe data drive; x-gvfs-show lists it in the file manager sidebar.
  fileSystems."/mnt/nvme" = {
    device = "/dev/disk/by-uuid/31e29b57-4c5c-42b3-ba7b-7c65043cb927";
    fsType = "ext4";
    options = [ "nofail" "x-gvfs-show" "x-gvfs-name=NVMe" ];
  };

  # 120 GB SATA SSD dedicated to Docker storage.
  fileSystems."/mnt/docker" = {
    device = "/dev/disk/by-uuid/f80ae8d5-9e58-4e4f-a8ed-d26184e9454c";
    fsType = "ext4";
    options = [ "nofail" "noatime" ];
  };

  # Keep rootless Docker's images, containers and build cache on the SATA SSD.
  # The SSD root is owned by janek, so dockerd creates this directory itself; if the
  # drive isn't mounted, the root-owned mountpoint makes dockerd fail instead of
  # filling the system disk.
  virtualisation.docker.rootless.daemon.settings.data-root = "/mnt/docker/data";
}
