{
	outputs = { self, nixpkgs, }: {
		inherit nixpkgs;
		system = "x86_64-linux";
		nixosModule.imports = [
			./configuration.nix
		];
	};
}
