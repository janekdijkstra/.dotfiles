Workstation: ```sudo nixos-rebuild switch --flake ~/.dotfiles#homeWorkstation```

Laptop: ```sudo nixos-rebuild switch --flake ~/.dotfiles#laptop```

# Updating

```nix flake update```

# Setup Steps

## Laptop (first install)

- clone this repo to `~/.dotfiles`
- run `cp /etc/nixos/hardware-configuration.nix hosts/laptop/hardware-configuration.nix`
- copy any `boot.initrd.luks` lines from `/etc/nixos/configuration.nix` to `hosts/laptop/configuration.nix`
- run `sudo nixos-rebuild switch --flake .#laptop --option experimental-features "nix-command flakes"`
- commit the hardware configuration

## Wireguard

- create `/etc/nixos/wireguard/wg0.conf`
- run `sudo systemctl start wg-quick-wg0.service`