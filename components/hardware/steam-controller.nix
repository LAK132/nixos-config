{ config, lib, pkgs, ... }:

let
	open-steam-controller =
		(pkgs.callPackage ./OpenSteamController/derivation.nix {});
in
{
	config = lib.mkIf config.lak-config.steam-controller.enable {
		users.users.lak132.packages = [
			open-steam-controller
		];

		services.udev.packages = [
			open-steam-controller
		];
	};
}
