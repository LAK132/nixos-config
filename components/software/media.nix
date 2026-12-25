{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.media.enable {
		users.users.lak132.packages = with pkgs; [
			spotify
			vlc
			ffmpeg
			(gelly.overrideAttrs (old: {
				postInstall = (old.postInstall or "") + ''
					substituteInPlace $out/share/applications/io.m51.Gelly.desktop \
						--replace-fail "Icon=io.m51.Gelly" "Icon=$out/share/icons/hicolor/scalable/apps/io.m51.Gelly.svg"
				'';
			}))
			(pkgs.python314Packages.beets.override {
				pluginOverrides = {
					beetcamp = {
						enable = true;
						propagatedBuildInputs = [ pkgs.python314Packages.beetcamp ];
					};
				};
			})
		];
	};
}
