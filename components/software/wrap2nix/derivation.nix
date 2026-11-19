{
	stdenv,
	lib,
	fetchFromGitHub,
	git,
	meson,
	ninja,
	gcc,
	python3,
}:

stdenv.mkDerivation (finalAttrs: {
	pname = "wrap2nix";
	version = "v0.1.5";
	meta.maintainers = [{
		name = "LAK132";
		github = "LAK132";
		githubId = 1386467;
	}];

	src = fetchFromGitHub {
		owner = "LAK132";
		repo = "lak";
		rev = "b365fe89c24a3e16f56bb3e3e8e9645a8f7c39ce";
		hash = "sha256-1WxbulwTp8YIOW+NlFJY6Kfoa0cReXPTJjOxjAGzI+o=";
	};

	mesonBuildType = "release";

	nativeBuildInputs = [
		git
		meson
		ninja
		gcc
		python3
	];

	mesonFlags = [
		(lib.mesonOption "lak_bounds_checks" "always")
		(lib.mesonOption "lak_install_targets" "wrap2nix")
	];
})
