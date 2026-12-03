{
	outputs = { self, nixpkgs, }: {
		nixosModule.imports = [
			./configuration.nix
		];
	};
}
