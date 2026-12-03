{ config, pkgs, ... }:

let
	nixpkgs-gdu-1-1-drv = pkgs.applyPatches {
		src = pkgs.path;
		patches = [
			(pkgs.fetchpatch2 {
				url = "https://github.com/NixOS/nixpkgs/compare/0666142580fb101b817c1cdaa87b765027ef5332...559caf15e76cc4408636d8acab3493ea893fec7c.diff?full_index=1";
				hash = "sha256-YOly0PsXpir59UVlCfknFfuLjZeqy177O/44o2+5yfA=";
			})
		];
	};
	nixpkgs-gdu-1-1 = import nixpkgs-gdu-1-1-drv { inherit (pkgs.stdenv) system; };
in
{
	hardware.uinput.enable = true;

	services.udev.packages = with nixpkgs-gdu-1-1.pkgs; [
		game-devices-udev-rules
		(pkgs.writeTextDir "etc/udev/rules.d/71-sony-motion-controls.rules" ''
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", KERNELS=="*054C:05C4*", ENV{ID_INPUT_ACCELEROMETER}=="1", TAG+="uaccess"
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", KERNELS=="*054C:09CC*", ENV{ID_INPUT_ACCELEROMETER}=="1", TAG+="uaccess"
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", KERNELS=="*054C:0DF2*", ENV{ID_INPUT_ACCELEROMETER}=="1", TAG+="uaccess"
		'')
		(pkgs.writeTextDir "etc/udev/rules.d/71-open-steam-controller-motion.rules" ''
			# DualShock 3
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="0268", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
			# DualShock 4
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="05c4", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
			# DualShock 4 Slim
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="09cc", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
			# DualSense Edge
			ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="0df2", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
		'')
	];
}
