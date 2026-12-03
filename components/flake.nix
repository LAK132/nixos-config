{
	inputs = {
		desktop.url = ./desktop;
		hardware.url = ./hardware;
		software.url = ./software;
	};

	outputs = { self, nixpkgs, desktop, hardware, software, ... }: {
		nixosModule = { config, lib, ... }: {
			imports = [
				desktop.nixosModule
				hardware.nixosModule
				software.nixosModule
				./lak132.nix
			];
		};
	};
}
