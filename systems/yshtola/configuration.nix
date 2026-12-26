{ config, pkgs, ... }:

{
	# --- boot ---

	boot = {
		supportedFilesystems = [ "ntfs" ];
		binfmt.emulatedSystems = [ "aarch64-linux" ];
	};

	programs.fuse.userAllowOther = true;
	fileSystems."/mnt/minfilia" = {
		device = "lak132@minfilia.lan:/mnt/nas";
		fsType = "sshfs";
		options = [
			"allow_other"
			"noatime"
			"_netdev"
			"noauto"
			"nofail"
			"x-systemd.automount"
			"x-systemd.idle-timeout=600"
			"x-systemd.device-timeout=10s"
			"x-systemd.mount-timeout=15s"
			"reconnect"
			"ServerAliveInterval=15"
			"ServerAliveCountMax=3"
			"ConnectTimeout=10"
			"StrictHostKeyChecking=accept-new"
			"IdentityFile=/var/secrets/minfilia_id_rsa"
		];
	};

	# --- networking ---

	networking = {
		hostName = "yshtola";
		networkmanager.enable = true;
	};

	# --- time ---

	time.timeZone = "Australia/Adelaide";

	# --- hardware ---

	services.xserver = {
		videoDrivers = [ "nvidia" ];
		wacom.enable = true;
	};

	services.udev.extraRules = ''
		# sony devices (particularly cameras)
		SUBSYSTEM=="usb", ATTR{idVendor}=="054c", MODE="0666"
	'';

# environment.systemPackages = with pkgs; [
#   (xivlauncher.overrideAttrs (oldAttrs: {
#     postInstall = (oldAttrs.postInstall or "") + ''
#       wrapProgram $out/bin/xivlauncher \
#         --set SDL_GAMECONTROLLERCONFIG "YOUR_COPIED_MAPPING_STRING_HERE"
#     '';
#   }))
# ];

# 0000a53e5e040000120b000000000000,Xbox Series X Controller,a:b0,b:b1,x:b2,y:b3,back:b8,guide:b10,start:b9,leftstick:b11,rightstick:b12,leftshoulder:b4,rightshoulder:b5,dpup:b13,dpdown:b14,dpleft:b15,dpright:b16,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:a2,righttrigger:a5,platform:Linux,

	services.gnome.glib-networking.enable = true;

	services.hardware.bolt.enable = true;

	hardware.nvidia.open = true; # RTX2060

	# --- software ---

	users.users.lak132.packages = with pkgs; [
		nicotine-plus
	];

	environment.systemPackages = with pkgs; [
		kdePackages.partitionmanager
	];

	nixpkgs.config.allowUnfree = true;

	programs.virt-manager.enable = true;

	users.groups.libvirtd.members = [ "lak132" ];
	users.users.lak132.extraGroups = [ "libvirtd" ];

	virtualisation.libvirtd.enable = true;

	virtualisation.spiceUSBRedirection.enable = true;

	# enable CUPS to print documents
	services.printing.enable = true;

	# --- lak-config ---

	lak-config = {
		desktop = "plasma";
		bluetooth.enable = true;
		controllers.enable = true;
		sound.enable = true;
		steam-controller.enable = true;
		dev.enable = true;
		gaming.enable = true;
		internet.enable = true;
		media.enable = true;
		multimedia.enable = true;
		office.enable = true;
		reverse-engineering.enable = true;
		social.enable = true;
	};
}
