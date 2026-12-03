{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.media.enable {
		users.users.lak132.packages = with pkgs; [
			spotify
			vlc
			ffmpeg
		];
	};
}
