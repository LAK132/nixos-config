{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs?ref=3fdc06c3f3be9f93c4b872764f30372495f0cc58";
		kernel-src = {
			url = "https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.65.tar.xz";
			flake = false;
		};
		ps3-nix = {
			url = "github:LAK132/ps3-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, kernel-src, ps3-nix }:
	let
		kernel = {
			src = kernel-src;
			version = "6.18.65";
		};
	in
	{
		system = "powerpc64-linux";
		platform = nixpkgs.lib.systems.examples.ppc64-elfv1 // {
			gcc = {
				cpu = "cell";
				tune = "cell";
			};
		};
		nixosModule = {
			imports = [
				(ps3-nix.lib.mkPs3Module kernel)
				./configuration.nix
			];
		};

		inherit nixpkgs;
		config = { allowUnfree = true; };
		overlays = [
			(final: prev: {
				libhwy = if prev.stdenv.hostPlatform.isPower64
					then prev.libhwy.overrideAttrs (old: {
						cmakeFlags = (old.cmakeFlags or []) ++ [
							"-DBUILD_TESTING=OFF"
							"-DHWY_ENABLE_EXAMPLES=OFF"
							"-DHWY_ENABLE_TESTS=OFF"
						];
						env = (old.env or {}) // {
							NIX_CFLAGS_COMPILE =
								toString (old.env.NIX_CFLAGS_COMPILE or "")
								+ " -mcpu=cell -maltivec -mno-vsx"
								+ '' -DHWY_BROKEN_TARGETS="(HWY_PPC8|HWY_PPC9|HWY_PPC10)"''
								+ " -DHWY_BROKEN_EMU128=0"
								+ " -DHWY_COMPILE_ONLY_EMU128";
						};
					})
					else prev.libhwy;
				mesa =
					let
						patchMesa = pkg: pkg.overrideAttrs (old: {
							postConfigure = (old.postConfigure or "") + ''
								sed -i 's/-Werror=format\b/-Wno-error=format/g' build.ninja
							'';
						});
					in
					if prev.stdenv.hostPlatform.isPower64
						then if prev.mesa?drivers
							then (patchMesa prev.mesa).overrideAttrs (old: {
								passthru = (old.passthru or {}) // {
									drivers = patchMesa prev.mesa.drivers;
								};
							})
							else patchMesa prev.mesa
						else prev.mesa;
			})
		];
		packages.default =
			nixosConfiguration: nixosConfiguration.config.system.build.ps3Image;
	};
}
