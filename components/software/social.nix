{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.social.enable {
		users.users.lak132.packages = with pkgs; [
			discord
			signal-desktop
		];
	};
}
