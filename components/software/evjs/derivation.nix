{
	stdenv,
	pkgs,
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

	src = pkgs.applyPatches {
		src = fetchFromGitHub {
			owner = "shumatech";
			repo = "evjs";
			tag = finalAttrs.version;
			hash = "sha256-7g5Oh3xX9SRJFiUymREdFmZzSvDQU33lIjEr7ObjtF8=";
		};
		patches = [
			./0001-fix-issue-seemingly-caused-by-operator-precedence.patch
		];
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
