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

	cargoHash = "sha256-7+mJhfdIQr1VmhuRSYkHhL3XU51xQF4EYe9Ongy0r+c=";

	src = fetchFromGitHub {
		owner = "LAK132";
		repo = "OpenSteamController";
		# tag = finalAttrs.version;
		rev = "5275295e6e6bdc539e9d2278f6623e6da6238a9c";
		hash = "sha256-TtlLCYIon0lcJEtznuYFCLzozk4V8SK574zQUCURLNw=";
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
