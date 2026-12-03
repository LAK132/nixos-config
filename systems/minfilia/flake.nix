{
	outputs = { self, nixpkgs, arion, }: {
		nixosModule.imports = [
			arion.nixosModules.arion
			./configuration.nix
		];
	};
}
