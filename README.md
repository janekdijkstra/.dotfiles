Workstation: ```sudo nixos-rebuild switch --flake ~/.dotfiles#homeWorkstation```

Laptop: ```sudo nixos-rebuild switch --flake ~/.dotfiles#laptop```

# Updating

```nix flake update```

# Setup Steps

## Wireguard

- create `/etc/nixos/wireguard/wg0.conf`
- run `sudo systemctl start wg-quick-wg0.service`


## Useful stuff

- Analyze disk usage with ncdu `nix-shell -p ncdu --command ncdu /`
