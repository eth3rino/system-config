{ pkgs, lib, config, inputs, ... }:

{
	# Should probably never change this. Future me may know better
	system.stateVersion = "25.05";
	# Must have this declared. ALWAYS. Probably would add more later on.
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	# nix-collect-garbage weekly for storage
	nix.gc = {
		automatic = true;
		dates = "weekly"; # also can use "daily"
		options = "--delete-older-than 7d"; # or "--delete-old"
	};


	imports = [
		# Must not edit hardware-configuration. Must leave first in list. Follow this rules strictly.
		./hardware-configuration.nix
		# System level packages
		./system-packages.nix

		# Hardware configuration modules
		./hardware

		# System level software configuration files
		./software

		./fonts.nix

		./environment-variables.nix
	];



	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;

	boot.kernelPackages = pkgs.linuxPackages;
	boot.kernelModules = [
		"thinkpad_acpi"
	];

	boot.extraModulePackages = [ 
		config.boot.kernelPackages.acpi_call 
	];
	boot.tmp.useTmpfs = true;

	services.fwupd.enable = true;

	programs.direnv = {
		enable = true;
		nix-direnv.enable = true;
	};

#	programs.xwayland.enable = true;

	# Hostname
	networking.hostName = "thinkpad";
	# User
	users.users.ether = {
		isNormalUser = true;
	#	hashedPassword = 
		extraGroups = [ "wheel" "video" "audio" "input" ];
		shell = pkgs.zsh;	
	};

	programs.zsh.enable = true;

	# Timezone and Locale
	time.timeZone = "America/Argentina/Buenos_Aires";
	i18n.defaultLocale = "en_US.UTF-8";



	# Console
	console = {
		font = "Lat2-Terminus16";
		keyMap = "us";
	};

	systemd.extraConfig = ''
		DefaultTimeoutStartSec = 10s
		DefaultTimeoutStopSec = 10s
	'';
}
