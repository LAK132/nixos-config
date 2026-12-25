{ config, pkgs, ... }:

{
	# --- boot ---

	boot = {
		supportedFilesystems = [ "ntfs" ];
	};

	fileSystems."/mnt/minfilia" = {
		device = "lak132@minfilia.lan:/mnt/nas";
		fsType = "sshfs";
		options = [
			"allow_other"
			"noatime"
			"_netdev"
			"x-systemd.automount"
			"reconnect"
			"ServerAliveInterval=15"
			"IdentityFile=/var/secrets/minfilia_id_rsa"
		];
	};

	# --- networking ---

	networking = {
		hostName = "matoya";
		# hostId = (builtins.substring 0 8 (builtins.readFile "/etc/machine-id"));
		networkmanager.enable = true;
	};

	# --- time ---

	time.timeZone = "Australia/Adelaide";

	# --- hardware ---

	services.xserver.videoDrivers = [ "nvidia" ];

	hardware.nvidia.open = false; # GTX960M

	# --- software ---

	nixpkgs.config.allowUnfree = true;

	users.users.lak132.packages = with pkgs; [
		abcde
	];

	# Enable CUPS to print documents.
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
		management.enable = true;
		media.enable = true;
		social.enable = true;
	};
}
