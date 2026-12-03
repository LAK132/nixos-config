{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.multimedia.enable {
		users.users.lak132.packages = with pkgs; [
			gimp
			rawtherapee
			# (callPackage ./rye/derivation.nix {})
		];
	};
}
