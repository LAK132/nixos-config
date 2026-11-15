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
		rev = "60324f1853f1918ede07e4ac2845d1d6be72f0e5";
		hash = "sha256-ut0Ua8J+0rXPXNDhgB/jhJaDRx62vPcKfcDxCHWstVI=";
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
	'';
})
