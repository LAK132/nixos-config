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
	];

	services.udev.extraRules = ''
		# Overrides specifically for the DS4 gyro/accel
		SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="054c", ENV{ID_MODEL_ID}=="09cc", ATTRS{name}=="*Motion Sensors", MODE="0666"
		SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="054c", ENV{ID_MODEL_ID}=="05c4", ATTRS{name}=="*Motion Sensors", MODE="0666"
	'';
}
