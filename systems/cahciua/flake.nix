{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs?ref=3fdc06c3f3be9f93c4b872764f30372495f0cc58";
		kernel-src = {
			url = "https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.6.tar.xz";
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
			version = "7.3.6";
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
				bullet = if final.stdenv.hostPlatform.isPower64
					then prev.bullet.overrideAttrs (old: {
						hardeningDisable = (old.hardeningDisable or []) ++ [
							"fortify"
							"format"
						];
						cmakeFlags = (old.cmakeFlags or []) ++ [
							"-DBUILD_EXTRAS=OFF"
							"-DBUILD_BULLET_ROBOTICS=OFF"
							"-DBUILD_BULLET2_DEMOS=OFF"
							"-DBUILD_CPU_DEMOS=OFF"
							"-DBUILD_OPENGL3_DEMOS=OFF"
							"-DBUILD_UNIT_TESTS=OFF"
						];
						env = (old.env or {}) // {
							NIX_CFLAGS_COMPILE =
								toString (old.env.NIX_CFLAGS_COMPILE or "") +
								" -DEIGEN_DONT_VECTORIZE";
						};
					})
					else prev.bullet;
				ibus = if final.stdenv.hostPlatform.isPower64
					then prev.ibus.overrideAttrs (old: {
						makeFlags = (old.makeFlags or []) ++ [
							"VALAFLAGS=--vapidir=${final.buildPackages.ibus.dev}/share/vala/vapi"
						];
						postConfigure = (old.postConfigure or "") + ''
							substituteInPlace Makefile --replace-fail "tools " ""
						'';
					})
					else prev.ibus;
				nss = if final.stdenv.hostPlatform.isPower64
					then prev.nss.overrideAttrs (old: {
						postPatch = (old.postPatch or "") + ''
							substituteInPlace lib/freebl/gcm.gyp \
								--replace-fail \
									'target_arch=="ppc64" or target_arch=="ppc64le"' \
									'disable_altivec==0 and disable_crypto_vsx==0 and (target_arch=="ppc64" or target_arch=="ppc64le")'
						'';
					})
					else prev.nss;
				libhwy = if final.stdenv.hostPlatform.isPower64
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
								+ " -DHWY_BROKEN_TARGETS=(HWY_PPC8|HWY_PPC9|HWY_PPC10)"
								+ " -DHWY_BROKEN_EMU128=0"
								+ " -DHWY_COMPILE_ONLY_EMU128";
						};
					})
					else prev.libhwy;
				libjxl = if final.stdenv.hostPlatform.isPower64
					then prev.libjxl.overrideAttrs (old: {
						env = (old.env or {}) // {
							NIX_CFLAGS_COMPILE =
								toString (old.env.NIX_CFLAGS_COMPILE or "")
								+ " -mcpu=cell -maltivec -mno-vsx"
								+ " -DHWY_BROKEN_TARGETS=(HWY_PPC8|HWY_PPC9|HWY_PPC10)"
								+ " -DHWY_BROKEN_EMU128=0"
								+ " -DHWY_COMPILE_ONLY_EMU128";
						};
					})
					else prev.libjxl;
				mesa =
					let
						patchMesa = pkg: pkg.overrideAttrs (old: {
							postConfigure = (old.postConfigure or "") + ''
								sed -i 's/-Werror=format\b/-Wno-error=format/g' build.ninja
							'';
						});
					in
					if final.stdenv.hostPlatform.isPower64
						then if prev.mesa?drivers
							then (patchMesa prev.mesa).overrideAttrs (old: {
								passthru = (old.passthru or {}) // {
									drivers = patchMesa prev.mesa.drivers;
								};
							})
							else patchMesa prev.mesa
						else prev.mesa;
				zlib-ng = if final.stdenv.hostPlatform.isPower64
					then prev.zlib-ng.overrideAttrs (old: {
						cmakeFlags = (old.cmakeFlags or []) ++ [
							"-DWITH_OPTIM=OFF"
							"-DWITH_NEW_STRATEGIES=OFF"
						];
					})
					else prev.zlib-ng;
				x264 = if final.stdenv.hostPlatform.isPower64
					then prev.x264.overrideAttrs (old: {
						configureFlags = (old.configureFlags or []) ++ [
							"--disable-asm"
						];
					})
					else prev.x264;
			})
		];
		packages.default =
			nixosConfiguration: nixosConfiguration.config.system.build.ps3Image;
	};
}
