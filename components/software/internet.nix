{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.internet.enable {
		users.users.lak132.packages = with pkgs; [
			firefox
		];
	};
}
