{
	outputs = { self, nixpkgs, arion, }: {
		inherit nixpkgs;
		system = "x86_64-linux";
		nixosModule.imports = [
			arion.nixosModules.arion
			./configuration.nix
		];
	};
}
