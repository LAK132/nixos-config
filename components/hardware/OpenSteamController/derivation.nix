{
	fetchFromGitHub,
	rustPlatform,
	pkg-config,
	systemd,
	dbus,
}:

rustPlatform.buildRustPackage (finalAttrs: {
	pname = "OpenSteamController";
	version = "v1.3.0";

	cargoHash = "sha256-KaFPSTl3NYT91Ujhutv3DYst4uv8ChDButYCUBEYHZ4=";

	src = fetchFromGitHub {
		owner = "LennardKittner";
		repo = "OpenSteamController";
		# tag = finalAttrs.version;
		rev = "e3ed2e3ced7b003c361df4cfbab4515da6e3e403";
		hash = "sha256-SBvF8BTVwmVpWSh1J3jh1SjdosWjUrdR3C1ZKbZoTsA=";
	};

	nativeBuildInputs = [
		pkg-config
	];

	buildInputs = [
		systemd
		dbus
	];

	postInstall = ''
		mkdir -p $out/lib/udev/rules.d
		cp $src/99-open-steam-controller.rules $out/lib/udev/rules.d/

		mkdir -p $out/share/applications
		cp $src/open-steam-controller.desktop $out/share/applications/open-steam-controller.desktop
		substituteInPlace $out/share/applications/open-steam-controller.desktop \
			--replace-fail "Icon=controller" "Icon=input-gaming" \
			--replace-fail "Exec=open-steam-controller" "Exec=$out/bin/open-steam-controller"

		cp $src/open-steam-controller.desktop $out/share/applications/open-steam-controller-xinput.desktop
		substituteInPlace $out/share/applications/open-steam-controller-xinput.desktop \
			--replace-fail "Icon=controller" "Icon=input-gaming" \
			--replace-fail "Name=Open Steam Controller" "Name=Open Steam Controller (XInput)" \
			--replace-fail "Exec=open-steam-controller" "Exec=$out/bin/open-steam-controller --xinput-mode"
	'';
})
