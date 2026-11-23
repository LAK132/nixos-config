{
	outputs = { self, nixpkgs }: {
		bluetooth = ./bluetooth.nix;
		controllers = ./controllers.nix;
		sound = ./sound.nix;
		steam-controller = ./steam-controller.nix;
	};
}
