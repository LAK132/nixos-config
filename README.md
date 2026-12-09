# Installation

1. Add the following to `/etc/nixos/configuration.nix`:
```nix
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	environment.systemPackages = with pkgs; [
		git
	];
```

2. `nixos-rebuild test`

3. Create an empty git repo somewhere (`~/nixos-config`)

4. Add `.gitignore` (`~/nixos-config/.gitignore`):
```
nixos-config/**
result
```

5. Clone this repo inside (`~/nixos-config/nixos-config`)

6. Copy `/etc/nixos/configuration.nix` (to `~/nixos-config/configuration.nix`)
and strip it to the bare minimum:
```nix
{ config, pkgs, ... }:

{
	imports = [ /etc/nixos/hardware-configuration.nix ];

	nix.settings.experimental-features = [ "nix-command" "flakes" ];
	environment.systemPackages = with pkgs; [ git ];

	boot.loader.systemd-boot.enable = true;
	boot.loader.systemd-boot.configurationLimit = 15;
	boot.loader.efi.canTouchEfiVariables = true;
	boot.loader.efi.efiSysMountPoint = "/boot/efi";

	# This value determines the NixOS release from which the default
	# settings for stateful data, like file locations and database versions
	# on your system were taken. It‘s perfectly fine and recommended to leave
	# this value at the release version of the first install of this system.
	# Before changing this value read the documentation for this option
	# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
	system.stateVersion = "26.11"; # Did you read the comment?
}
```

7. Add `flake.nix` (`~/nixos-config/flake.nix`):
```nix
{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		nixos-config = {
			url = "git+file:/home/lak132/nixos-config/nixos-config";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, nixos-config }: {
		nixosConfigurations.REPLACE_WITH_SYSTEM_CHOICE = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [
				nixos-configuration.nixosModules.REPLACE_WITH_SYSTEM_CHOICE
				./configuration.nix
			];
		};
	};
}
```

8. Make initial commit

9. `nix flake update nixos-config`

10. `nixos-rebuild build --flake .#REPLACE_WITH_SYSTEM_CHOICE --impure`

11. `sudo nixos-rebuild test --flake .#REPLACE_WITH_SYSTEM_CHOICE --impure`
and test that the system works

12. `sudo nixos-rebuild boot --flake .#REPLACE_WITH_SYSTEM_CHOICE --impure`

13. Commit `flake.lock`

# Tips

- The computer must use UEFI boot in order to use systemd-boot

- `update.sh`:
```
nix flake update nixos-config
```

- `rebuild.sh` (`./rebuild.sh build`, `sudo ./rebuild.sh switch`):
```
ACTION=$1
shift
nixos-rebuild $ACTION --flake .#REPLACE_WITH_SYSTEM_CHOICE --impure $*
```

# Systems

- `codingway` minimal dev streaming setup
- `halmarut` X220
- `kicodora` Pine64 PinePhone Braveheart (1.2b upgrade) with keyboard
- `matoya` MSI GE62 6QD Apache Pro
- `minfilia` TR 1920X NAS
- `mylla` workbench desktop
- `ryne` X240
- `yshtola` R9 7950X RTX2060 desktop
