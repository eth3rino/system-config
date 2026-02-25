{ config, inputs, lib, pkgs, ... }:

{
        # Probably shouldn't change.. like ever. Future me may know better
        system.stateVersion = "25.05";
	#programs.home-manager.enable = true;
	nix.settings.experimental-features = [ "nix-command" "flakes" ];


	# nix-collect-garbage weekly
	nix.gc = 
	{
		automatic = true;
		dates = "weekly"; # also can use "daily"
		options = "--delete-older-than 7d"; # or "--delete-old"
	};


        imports = 
        [
		# Do not touch hardware-configuration.nix, leave first in list
                ./hardware/hardware-configuration.nix
		# System enviroment packages
		./system-packages.nix


		# Hardware configuration modules
		./hardware


		# Software configuration modules	
		./software
        ];


	
        # Bootloader
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
	
	boot.kernelPackages = pkgs.linuxPackages;
	boot.tmp.useTmpfs = true;


        # Hostname
        networking.hostName = "nixos";
        # User
        users.users.ether = 
        {
                isNormalUser = true;
		hashedPassword = "$6$3e.rMTeytOf9CQo1$mmqEdj/F3WfYY1NC.GW2YBhwCcezBPG57gtywpkYOU8hk/QxzqTMM811WkDO8eyNOzU34LqMVKXJ7FAky24tN/";
                extraGroups = [ "wheel" "video" "audio" "input" ];
		shell = pkgs.fish;	
                packages = with pkgs;
                [
	                tree
                ];
        };

        # Timezone and Locale
        time.timeZone = "America/Argentina/Buenos_Aires";
        i18n.defaultLocale = "en_US.UTF-8";


        # Console
        console = 
        {
                font = "Lat2-Terminus16";
                keyMap = "us";
        };

	systemd.extraConfig = ''
		DefaultTimeoutStartSec = 10s
		DefaultTimeoutStopSec = 10s
	'';

	## Services
	services.printing.enable = false;
	hardware.bluetooth.enable = false;
	systemd.services."ModemManager.service".enable = false;
	security.apparmor.enable = false;
	services.avahi.enable = false;
	systemd.services."rpcbind.service".enable = false;
#	services.snapd.enable = false;
	systemd.services."snapd.service".enable = false;
	systemd.services."snapd.socket".enable = false;

}
