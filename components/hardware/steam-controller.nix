{ config, pkgs, ... }:

let
	open-steam-controller =
		(pkgs.callPackage ./OpenSteamController/derivation.nix {});
in
{
	users.users.lak132.packages = [
		open-steam-controller
	];

	services.udev.packages = [
		open-steam-controller
	];
}
