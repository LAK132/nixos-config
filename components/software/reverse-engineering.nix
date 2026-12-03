{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.reverse-engineering.enable {
		users.users.lak132.packages = with pkgs; [
			ghidra-bin
		];
	};
}
