{
	outputs = { self, nixpkgs, ... }: {
		nixosModule = { config, lib, ... }: {
			imports = [
				./mate.nix
				./plasma.nix
			];

			options.lak-config.desktop = lib.mkOption {
				type = lib.types.enum [ "mate" "plasma" ];
				default = "mate";
				description = "Desktop environment to use";
			};
		};
	};
}
