{
	stdenv,
	fetchFromGitHub,
	autoreconfHook,
	gcc,
	pkg-config,
	ncurses,
	sqlite,
}:

stdenv.mkDerivation (finalAttrs: {
	pname = "evjs";
	version = "v0.1.0";

	src = fetchFromGitHub {
		owner = "shumatech";
		repo = "evjs";
		tag = finalAttrs.version;
		hash = "sha256-7g5Oh3xX9SRJFiUymREdFmZzSvDQU33lIjEr7ObjtF8=";
	};

	nativeBuildInputs = [
		autoreconfHook
		gcc
		pkg-config
		ncurses
		sqlite
	];

	buildInput = [
		ncurses
		sqlite
	];

	buildFlagsArray = [
		"CFLAGS=-Wno-format-security"
	];
})
