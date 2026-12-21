{
	outputs = { self, nixpkgs, arion, }: {
		system = "x86_64-linux";
		nixosModule.imports = [
			arion.nixosModules.arion
			./configuration.nix
		];
	};
}
