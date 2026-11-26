{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
		components.url = ./../../components;
	};

	outputs = { self, nixpkgs, components }: {
		config = args: nixpkgs.lib.nixosSystem (args // {
			system = "x86_64-linux";
			modules = args.modules ++ [
				./configuration.nix
				components.lak132
				components.display.plasma
				components.hardware.bluetooth
				components.hardware.controllers
				components.hardware.sound
				components.hardware.steam-controller
				components.software.dev
				components.software.gaming
				components.software.internet
				components.software.media
				components.software.multimedia
				components.software.office
				components.software.reverse-engineering
				components.software.social
			];
		});
	};
}
