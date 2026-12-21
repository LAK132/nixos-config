{
	inputs = {
  	nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
		components.url = ./components;
		systems.url = ./systems;
	};

	outputs = { self, nixpkgs, components, systems, ... }:
	let
		inherit (nixpkgs) lib;
		forAllSystems = lib.genAttrs lib.platforms.linux;
	in
	{
		nixosModules = builtins.mapAttrs (_: system: {
			imports = [
				components.nixosModule
				system.nixosModule
			];
		}) systems;

		nixosConfigurations = builtins.mapAttrs (name: system:
			(extra-modules: system.nixpkgs.lib.nixosSystem {
				system = system.system;
				modules = extra-modules ++ [ self.nixosModules.${name} ];
			})) systems;

		packages = forAllSystems (buildSystem: {
			kicodora = extra-modules:
				(self.nixosConfigurations.kicodora extra-modules)
					.config.mobile.outputs.default;
		});
	};
}
