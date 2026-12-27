{ config, pkgs, lib, ... }:

{
	# --- boot ---

	boot = {
		kernelParams = [ "video=ps3fb:mode:7" ];
	};

	# --- networking ---

	networking = {
		hostName = "cahciua";
	};

	# --- time ---

	time.timeZone = "Australia/Adelaide";

	# --- hardware ---

	hardware.graphics.enable = false;
	lak-config.sound.enable = false;

	specialisation.hardware.inheritParentConfig = true;
	specialisation.hardware.configuration = {
		hardware.graphics.enable = lib.mkForce true;
		lak-config.sound.enable = lib.mkForce true;
	};

	systemd.services.activate-hardware-specialisation = {
		description = "Switch to graphics/sound specialisation after swap is ready";
		after = [ "multi-user.target" "swap.target" ];
		wants = [ "swap.target" ];
		wantedBy = [ "multi-user.target" ];
		serviceConfig = {
			Type = "oneshot";
			ExecStartPre = "${pkgs.coreutils}/bin/sleep 30";
			ExecStart = "/run/booted-system/specialisation/hardware/bin/switch-to-configuration test";
		};
	};

	# --- software ---

	services.openssh.enable = true;

	environment.systemPackages = with pkgs; [
		htop
	];

	# --- lak-config ---

	lak-config.desktop = "none";
}
