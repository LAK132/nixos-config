{
	inputs = {
  	nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
		components.url = ./components;
		systems.url = ./systems;
	};

	outputs = { self, nixpkgs, components, systems, ... }: {
		nixosModules = {
			codingway.imports = [
				components.nixosModule
				systems.nixosModules.codingway
			];
			halmarut.imports = [
				components.nixosModule
				systems.nixosModules.halmarut
			];
			kicodora.imports = [
				components.nixosModule
				systems.nixosModules.kicodora
			];
			matoya.imports = [
				components.nixosModule
				systems.nixosModules.matoya
			];
			minfilia.imports = [
				components.nixosModule
				systems.nixosModules.minfilia
			];
			mylla.imports = [
				components.nixosModule
				systems.nixosModules.mylla
			];
			ryne.imports = [
				components.nixosModule
				systems.nixosModules.ryne
			];
			yshtola.imports = [
				components.nixosModule
				systems.nixosModules.yshtola
			];
		};
	};
}
