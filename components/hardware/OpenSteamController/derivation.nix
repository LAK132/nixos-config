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

	cargoHash = "sha256-TAJrFTPCwTnZoUOuzidFOhmn0mfv7TODibLFvWHJJH0=";

	src = fetchFromGitHub {
		owner = "LAK132";
		repo = "OpenSteamController";
		# tag = finalAttrs.version;
		rev = "c42227674e6460c361b68e477f47e4b59a47d2d8";
		hash = "sha256-uiMtsbKjaR5mnz2baCI/YqjycgQ4/yhe4SccTxQMPEI=";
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
			--replace-fail "Exec=open-steam-controller" "Exec=$out/bin/open-steam-controller -e x360"
	'';
})
