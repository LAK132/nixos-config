{
	inputs = {
		filestash-nix.url = "github:matthewcroughan/filestash-nix";
	};

	outputs = { self, nixpkgs, filestash-nix, arion }: {
		inherit nixpkgs;
		system = "x86_64-linux";
		nixosModule.imports = [
			arion.nixosModules.arion
			filestash-nix.nixosModule {
				services.filestash.enable = true;
			}
			./configuration.nix
		];
	};
}
