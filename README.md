# My NixOS Configuration

Official Website: https://nixos.org

On initial install, `secureBoot.enable` must be commented out or set to false. Follow instructions from this [wiki](https://wiki.nixos.org/wiki/Limine) and rebuild before rebooting.

Command to rebuild while in directory
```sh
sudo nixos-rebuild switch --flake .#host-name
```

```sh
sudo nixos-rebuild switch --flake "path:$(pwd)"
```
