{ pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		# Audio
		pavucontrol
		alsa-utils

		# You know what these are for 
		git
		curl
		wget
		tree
		neovim
		lm_sensors

		brightnessctl

		intel-gpu-tools
		iw

                bluez

		# Battery and power utilities
		upower-notify
		acpi
		powertop


		qt5.qtwayland
		qt6.qtwayland
	];
}
