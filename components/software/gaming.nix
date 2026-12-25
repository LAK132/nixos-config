{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.gaming.enable {
		programs.steam = {
			enable = true;
			remotePlay.openFirewall = true;
			dedicatedServer.openFirewall = true;
		};

		users.users.lak132.packages = with pkgs; [
			steam-run
			# https://github.com/dotnet/runtime/issues/133449
			(xivlauncher.overrideAttrs (old: {
				DOTNET_gcServer = "0";
				DOTNET_GCNoAffinitize = "1";
			}))
			lutris
			ftb-app
		];
	};
}
