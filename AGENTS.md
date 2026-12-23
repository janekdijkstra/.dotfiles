# Repository guidance

## Configuration wiring
- Flake targets are `nixosConfigurations.homeWorkstation` (hostname `nixos`) and `nixosConfigurations.laptop` (hostname `laptop`); use the explicit flake target in rebuild commands. The commands below use `homeWorkstation`; substitute `laptop` as needed.
- For each target, `flake.nix` loads `hosts/<host>/configuration.nix` and the Home Manager NixOS module. The host config imports its own `hardware-configuration.nix` and the shared `hosts/common/configuration.nix`, which loads `modules/home-manager/home.nix` for user `janek`; Home Manager changes are applied through the NixOS rebuild, with no standalone `homeConfigurations` output.
- Modules are activated through explicit imports. In `hosts/home-workstation/home.nix`, the `zsh.nix` and `vscode.nix` imports are commented out; editing those modules alone has no effect.
- Nixpkgs tracks `nixos-unstable`; Home Manager follows the same nixpkgs input. Keep `system.stateVersion` and `home.stateVersion` at `25.05` during dependency updates unless intentionally migrating state compatibility.
- `hosts/<host>/hardware-configuration.nix` is generated and contains machine-specific disks; put ordinary system changes in `hosts/common/configuration.nix`, the host's `configuration.nix`, or imported modules. The laptop's file is a placeholder that throws until replaced with the generated one.

## Commands (repository root)
- Evaluate the system derivation without building: `nix eval --raw .#nixosConfigurations.homeWorkstation.config.system.build.toplevel.drvPath`.
- Build without activating: `nix build .#nixosConfigurations.homeWorkstation.config.system.build.toplevel --no-link`.
- Apply the system and Home Manager configuration: `sudo nixos-rebuild switch --flake .#homeWorkstation`.
- Update pinned inputs: `nix flake update` (changes `flake.lock`).
- There is no configured test suite, formatter, or flake `checks` output; use system evaluation/build for Nix changes.
- New files referenced by Nix must be Git-tracked for the Git-backed flake to include them.

## Desktop and local prerequisites
- `modules/home-manager/dux-shell.nix` sets up the Dux desktop as user units: shell (`dms`), calendar (`dcal`), and file search (`dsearch`). Shell settings are not managed by Nix. Their inputs are pinned to release tags in `flake.nix`, so `nix flake update` alone does not move them to a newer release; keep the tags in step.
- The initial wallpaper is the live checkout path `~/.dotfiles/theme/forrest.jpg`, written only if the shell has no session file yet.
- `modules/home-manager/wofi.nix`, `theme/start.sh`, and `theme/volume.qml` are unused; the Dux shell replaces them.
- WireGuard requires the external `/etc/nixos/wireguard/wg0.conf`; the README documents starting it with `sudo systemctl start wg-quick-wg0.service`.
