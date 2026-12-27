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

		mkCrossNixosSystem = name: system: extra-modules:
			forAllSystems (buildSystem:
			let
				pkgs = import system.nixpkgs {
					localSystem = buildSystem;
					crossSystem = system.platform or system.system;
					overlays = system.overlays or [];
					config = system.config or {};
				};
			in
			system.nixpkgs.lib.nixosSystem {
				modules =
					[ { nixpkgs.pkgs = pkgs; } ] ++
					(lib.optionals (system?platform) [ {
						nixpkgs.hostPlatform = system.nixpkgs.lib.mkForce system.platform;
					} ]) ++
					extra-modules ++
					[ nixosModules.${name} ];
			});

		crossSystems =
			lib.filterAttrs (_: s: s?packages && s.packages?default) systems;

		configurations =
			(builtins.mapAttrs mkNixosSystem systems) //
			(builtins.mapAttrs mkCrossNixosSystem crossSystems);

		packageConfigurations = confs:
			forAllSystems (buildSystem:
				(builtins.mapAttrs (name: system:
					system.packages.default confs.${name}.${buildSystem})
					(lib.filterAttrs (n: _: confs?${n}) crossSystems)));
	in
	{
		inherit nixosModules;

		nixosConfigurations = configurations;

		# packages = nixos-config.packages self.nixosConfigurations;
		packages = packageConfigurations;
	};
}
