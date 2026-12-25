{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.management.enable {
		users.users.lak132.packages = with pkgs; [
			qdirstat
		];
	};
}
