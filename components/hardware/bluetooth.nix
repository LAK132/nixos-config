{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.bluetooth.enable {
		hardware.bluetooth = {
			enable = true;
			powerOnBoot = true;
			settings = {
				General = {
					Experimental = true;
					FastConnectable = true;
				};
				Policy = {
					AutoEnable = true;
				};
			};
		};

		services.blueman.enable = true;
	};
}
