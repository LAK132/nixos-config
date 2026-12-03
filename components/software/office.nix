{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.office.enable {
		users.users.lak132.packages = with pkgs; [
			libreoffice
		];
	};
}
