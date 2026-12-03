{ config, pkgs, ... }:

{
	# --- boot ---

	boot = {
		supportedFilesystems = [ "ntfs" ];
	};

	# --- networking ---

	networking = {
		hostName = "mylla";
		networkmanager.enable = true;
	};

	programs.nm-applet.enable = true;

	# --- time ---

	time.timeZone = "Australia/Adelaide";

	# --- hardware ---

	# --- software ---

	nixpkgs.config.allowUnfree = true;

	# enable CUPS to print documents
	services.printing.enable = true;

	# --- lak-config ---

	lak-config = {
		desktop = "mate";
		sound.enable = true;
		dev.enable = true;
		internet.enable = true;
		media.enable = true;
		social.enable = true;
	};
}
