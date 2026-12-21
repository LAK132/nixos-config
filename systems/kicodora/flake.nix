{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
		mobile-nixos = {
			url = "github:LAK132/mobile-nixos/f297850d2a025f52e0102aa5b19730b842d64919";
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
	};
}
