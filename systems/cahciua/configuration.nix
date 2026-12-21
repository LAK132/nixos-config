{ config, pkgs, ... }:

{
	# --- boot ---

	boot = {
	};

	# --- networking ---

	networking = {
		hostName = "cahciua";
		networkmanager.enable = true;
	};

	# --- time ---

	time.timeZone = "Australia/Adelaide";

	# --- hardware ---

	hardware.graphics.enable = true;

	# --- software ---

	services.openssh.enable = true;

	environment.systemPackages = with pkgs; [
		htop
	];

	# --- lak-config ---

	lak-config = {
		desktop = "none";
		sound.enable = true;
	};
}
