{ config, lib, pkgs, ... }:

{
	config = lib.mkIf (config.lak-config.desktop == "plasma") {
		services = {
			xserver = {
				enable = true;
				xkb = {
					layout = "au";
					variant = "";
				};
			};
			displayManager.sddm.enable = true;
			desktopManager.plasma6.enable = true;
		};

		hardware.graphics.enable = true;
	};
}
