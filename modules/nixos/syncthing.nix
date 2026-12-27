# Syncthing runs as janek and syncs ~/Documents.  Folder and device settings
# are applied on every service start, so changes made in the web UI
# (http://127.0.0.1:8384) are reverted; add peers here instead.
{ lib, ... }:
let
  # Device IDs of the machines to sync with.  Get a machine's ID from the web
  # UI (Actions -> Show ID) or with `syncthing device-id` once it has run.
  devices = {
    # laptop.id = "XXXXXXX-XXXXXXX-XXXXXXX-XXXXXXX-XXXXXXX-XXXXXXX-XXXXXXX-XXXXXXX";
  };
in
{
  services.syncthing = {
    enable = true;
    user = "janek";
    group = "users";
    dataDir = "/home/janek";
    configDir = "/home/janek/.config/syncthing";
    openDefaultPorts = true;

    settings = {
      inherit devices;
      folders.documents = {
        label = "Documents";
        path = "/home/janek/Documents";
        devices = lib.attrNames devices;
      };
    };
  };
}
