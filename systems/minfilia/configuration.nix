{ config, pkgs, ... }:

{
	# --- boot ---

	boot = {
		kernelPackages = pkgs.linuxPackages_6_6;
		supportedFilesystems = [ "zfs" ];
		zfs = {
			extraPools = [ "data1" ];
			forceImportRoot = false;
		};
	};

	# --- networking ---

	networking = {
		hostName = "minfilia";
		hostId = (builtins.substring 0 8 (builtins.readFile "/etc/machine-id"));
		networkmanager.enable = true;
		firewall.enable = true;
		firewall.allowPing = true;
		firewall.allowedTCPPorts = [
			23
			80
			443
			5357 # wsdd
			445 139
			8334 # filebrowser
			25565 25575 # minecraft
		];
		firewall.allowedUDPPorts = [
			3702 # wsdd
			137 138
			25565 25575 # minecraft
		];
	};

	# --- time ---

	time.timeZone = "Australia/Adelaide";

	# --- hardware ---

	# --- software ---

	nixpkgs.config.allowUnfree = true;

	environment.systemPackages = with pkgs; [
		zfs
		docker-compose
		gparted
		vscode
		fastfetch
		speedtest-cli
		unzip
		javaPackages.compiler.temurin-bin.jre-21
	];

	users.users.lak132.packages = with pkgs; [
		firefox
	];

	users.extraGroups.docker.members = [ "lak132" ];

	programs.nm-applet.enable = true;

	services.zfs.autoScrub.enable = true;

	nix.settings = {
		substituters = [
			"https://cache.flox.dev"
		];
		trusted-public-keys = [
			"flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
		];
	};
	# nixpkgs.config.cudaSupport = true;
	nixpkgs.overlays = [(final: prev: {
		jellfin-ffmpeg = prev.jellyfin-ffmpeg.override {
			cudaSupport = true;
		};
	})];
	services.jellyfin = {
		enable = true;
		openFirewall = true;
		cacheDir = "/mnt/jellyfin/cache";
		dataDir = "/mnt/jellyfin/data";
		hardwareAcceleration = {
			enable = true;
			device = "/dev/dri/by-path/pci-0000:41:00.0-render";
			type = "nvenc";
		};
	};

	services.navidrome = {
		enable = true;
		openFirewall = true;
		settings = {
			Address = "0.0.0.0";
			MusicFolder = "/mnt/nas/LAK132/Navidrome/Music";
			PlaylistsPath = "/mnt/nas/LAK132/Navidrome/Playlists";
			CoverArtPriority = "cover.jpg, cover.png";
			DiscArtPriority = "";
		};
	};

	services.ps3netsrv = {
		enable = true;
		openFirewall = true;
		whitelist = "192.168.88.*";
		rootdirectory = "/mnt/ps3/games";
	};

	virtualisation.arion = {
		backend = "docker";
		projects.nginx-hosting.settings = {
			services = {
				nginx-proxy-manager.service = {
					image = "jc21/nginx-proxy-manager:latest";
					volumes = [
						"/home/lak132/nginx/data:/data"
						"/home/lak132/nginx/letsencrypt:/etc/letsencrypt"
					];
					ports = [
						"80:80"
						"443:443"
						"81:81"
					];
				};
				filebrowser.service = {
					image = "filebrowser/filebrowser:latest";
					volumes = [
						"/mnt/nas:/srv"
						"/home/lak132/filebrowser/database:/database"
						"/home/lak132/filebrowser/config:/config"
					];
					ports = [
						"8334:80"
					];
				};
			};
		};
	};

	services.samba-wsdd.enable = true; # make shared visible for Win10 clients
	services.samba = {
		enable = true;
		nmbd.enable = true;
		winbindd.enable = true;
		openFirewall = true;
		settings = {
			global = {
				"workgroup" = "WORKGROUP";
				"server string" = "MINFILIA";
				"server role" = "standalone";
				"netbios name" = "MINFILIA";
				"security" = "user";
				# "user sendfile" = "yes";
				"min protocol" = "smb2";
				# "max protocol" = "smb3";
				# note: local host is the ipv6 localhost ::1
				"hosts allow" = "192.168.0.0/16 127.0.0.1 localhost";
				"hosts deny" = "0.0.0.0/0";
				"guest account" = "nobody";
				"map to guest" = "bad user";
				# "map to guest" = "never";
				# "valid users" = "lak132, nobody";
				"veto files" = "/._*/.DS_Store/";
				"delete veto files" = "yes";
			};
			Public = {
				path = "/mnt/nas/Public";
				browseable = "yes";
				"read only" = "no";
				"guest ok" = "yes";
				"create mask" = "0644";
				"directory mask" = "0755";
			};
			LAK132 = {
				path = "/mnt/nas/LAK132";
				browseable = "yes";
				"read only" = "no";
				"guest ok" = "no";
				"create mask" = "0644";
				"directory mask" = "0755";
			};
		};
	};

	# --- lak-config ---

	lak-config.desktop = "mate";
}
