{ config, lib, pkgs, ... }:

{
	config = lib.mkIf config.lak-config.controllers.enable {
		hardware.uinput.enable = true;

		services.udev.packages = with pkgs; [
			game-devices-udev-rules
			(writeTextDir "etc/udev/rules.d/71-sony-motion-controls.rules" ''
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", KERNELS=="*054C:05C4*", ENV{ID_INPUT_ACCELEROMETER}=="1", TAG+="uaccess"
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", KERNELS=="*054C:09CC*", ENV{ID_INPUT_ACCELEROMETER}=="1", TAG+="uaccess"
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", KERNELS=="*054C:0DF2*", ENV{ID_INPUT_ACCELEROMETER}=="1", TAG+="uaccess"
			'')
			(writeTextDir "etc/udev/rules.d/71-open-steam-controller-motion.rules" ''
				# DualShock 3
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="0268", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
				# DualShock 4
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="05c4", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
				# DualShock 4 Slim
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="09cc", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
				# DualSense Edge
				ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*|input*", ATTRS{id/vendor}=="054c", ATTRS{id/product}=="0df2", ENV{ID_INPUT_ACCELEROMETER}=="1", MODE="0660", TAG+="uaccess"
			'')
		];
	};
}
