{
	outputs = { self, nixpkgs, ... }: {
		nixosModule = { config, lib, ... }: {
			imports = [
				./mate.nix
				./plasma.nix
			];

			options.lak-config.desktop = lib.mkOption {
				type = lib.types.enum [ "none" "mate" "plasma" ];
				default = "none";
				description = "Desktop environment to use";
			};
		};
	};
}
