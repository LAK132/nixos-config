{
	inputs = {
  	nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
		components.url = ./components;
		systems.url = ./systems;
	};

	outputs = { self, nixpkgs, components, systems, ... }: {
		nixosModules = builtins.mapAttrs (_: system: {
			imports = [
				system.nixosModule
				components.nixosModule
			];
		}) systems;

		nixosConfigurations = builtins.mapAttrs (name: system:
			(extra-modules: nixpkgs.lib.nixosSystem {
				system = system.system;
				modules = [ self.nixosModules.${name} ] ++ extra-modules;
			})) systems;
	};
}
