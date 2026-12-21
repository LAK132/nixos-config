{
	outputs = { self, nixpkgs, }: {
		system = "x86_64-linux";
		nixosModule.imports = [
			./configuration.nix
		];
	};
}
