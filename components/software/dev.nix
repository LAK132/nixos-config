{ inputs, }:
{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.dev.enable {
		environment.systemPackages = with pkgs; [
			git
			gcc
			meson
			cmake
			python3
			usbutils
			fastfetch
			wine64
			rustup
			gparted
		];

		users.users.lak132.packages = with pkgs; [
			winetricks
			vscode
			clang-tools # clang-format
			ddd
			(callPackage ./evjs/derivation.nix {})
			inputs.binex.packages.${pkgs.stdenv.hostPlatform.system}.default
			inputs.lak.packages.${pkgs.stdenv.hostPlatform.system}.default
		];
	};
}
