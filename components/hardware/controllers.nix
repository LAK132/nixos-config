{ config, pkgs, ... }:

{
	services.udev.packages = with pkgs; [
		game-devices-udev-rules
	];

	services.udev.extraRules = ''
		# Overrides specifically for the DS4 gyro/accel
		SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="054c", ENV{ID_MODEL_ID}=="09cc", ATTRS{name}=="*Motion Sensors", MODE="0666"
		SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="054c", ENV{ID_MODEL_ID}=="05c4", ATTRS{name}=="*Motion Sensors", MODE="0666"
	'';
}
