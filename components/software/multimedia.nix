{ inputs, }:
{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.multimedia.enable {
		users.users.lak132.packages = with pkgs; [
			gimp
			rawtherapee
			inputs.rye.packages.${pkgs.stdenv.hostPlatform.system}.default
		];
	};
}
