{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		mobile-nixos = {
			url = "github:LAK132/mobile-nixos/96ebc3182a44b5b17e8dc5bb7c300f2310a97581";
			flake = false;
		};
	};

	outputs = { self, nixpkgs, mobile-nixos, }: {
		system = "aarch64-linux";
		nixosModule.imports = [
			(import "${mobile-nixos}/lib/configuration.nix" {
				device = "pine64-pinephone";
			})
			./configuration.nix
			"${mobile-nixos}/examples/phosh/phosh.nix"
			"${mobile-nixos}/examples/common-configuration.nix"
		];

		inherit nixpkgs;
		config = { allowUnfree = true; };
		packages.default =
			nixosConfiguration: nixosConfiguration.config.mobile.outputs.default;
	};
}
