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

		nixosModules = builtins.mapAttrs (_: system: {
			imports = [
				components.nixosModule
				system.nixosModule
			];
		}) systems;

		mkNixosSystem = name: system:
			(extra-modules: nixpkgs.lib.nixosSystem {
				system = system.system;
				modules = extra-modules ++ [ nixosModules.${name} ];
			});

		mkCrossNixosSystem = buildSystem: name: system:
			let
				pkgs = import system.nixpkgs {
					localSystem = buildSystem;
					crossSystem = system.system;
					overlays = system.overlays or [];
					config = system.config or {};
				};
			in
			(extra-modules: nixpkgs.lib.nixosSystem {
				modules =
					[ { nixpkgs.pkgs = pkgs; } ] ++
					extra-modules ++
					[ nixosModules.${name} ];
			});

		nativeConfigurations = (builtins.mapAttrs (name: system:
			mkNixosSystem name system) systems);

		packageSystems =
			lib.filterAttrs (_: s: s?packages && s.packages?default) systems;

		crossConfigurations = forAllSystems (buildSystem:
			(builtins.mapAttrs (name: system:
				(extra-modules:
					system.packages.default
						((mkCrossNixosSystem buildSystem name system) extra-modules)))
				packageSystems));
	in
	{
		inherit nixosModules;

		nixosConfigurations = nativeConfigurations;

		packages = crossConfigurations;
	};
}
