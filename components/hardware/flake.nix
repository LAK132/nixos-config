{
	outputs = { self, nixpkgs, ... }: {
		nixosModule = { config, lib, ... }: {
			imports = [
				./bluetooth.nix
				./controllers.nix
				./sound.nix
				./steam-controller.nix
			];

			options.lak-config.bluetooth.enable = lib.mkEnableOption "Bluetooth";
			options.lak-config.controllers.enable = lib.mkEnableOption "Controllers";
			options.lak-config.sound.enable = lib.mkEnableOption "Sound";
			options.lak-config.steam-controller.enable = lib.mkEnableOption "Steam Controller";
		};
	};
}
