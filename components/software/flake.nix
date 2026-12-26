{
	inputs = {
		lak.url = "github:LAK132/lak";
		binex.url = "github:LAK132/binex";
		rye.url = "github:LAK132/rye";
		ps3netsrv.url = "github:LAK132/ps3netsrv-nix";
	};
	outputs = { self, nixpkgs, ... }@inputs:
	let
		importApply = src: nixpkgs.lib.modules.importApply src { inherit inputs; };
	in
	{
		nixosModule = { config, lib, ... }: {
			imports = [
				(importApply ./dev.nix)
				./gaming.nix
				./internet.nix
				./management.nix
				./media.nix
				(importApply ./multimedia.nix)
				./office.nix
				inputs.ps3netsrv.nixosModules.default
				./reverse-engineering.nix
				./social.nix
			];

			options.lak-config.dev.enable = lib.mkEnableOption "Dev";
			options.lak-config.gaming.enable = lib.mkEnableOption "Gaming";
			options.lak-config.internet.enable = lib.mkEnableOption "Internet";
			options.lak-config.management.enable = lib.mkEnableOption "Management";
			options.lak-config.media.enable = lib.mkEnableOption "Media";
			options.lak-config.multimedia.enable = lib.mkEnableOption "Multimedia";
			options.lak-config.office.enable = lib.mkEnableOption "Office";
			options.lak-config.reverse-engineering.enable = lib.mkEnableOption "Reverse engineering";
			options.lak-config.social.enable = lib.mkEnableOption "Social";
		};
	};
}
