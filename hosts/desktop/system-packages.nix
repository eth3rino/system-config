{ config, inputs, pkgs, ... }:

{
	environment.systemPackages = with pkgs;
	[
		# Audio
		alsa-utils
		pavucontrol

		# Download utilities?
		git
		wget
		curl




		lm_sensors
	#	ethtool
	#	pciutils
	#	usbutils
	#	strace
	#	lstrace
	#	lsof
		vulkan-tools
		mesa
		radeontop
		corectrl
		libva-utils
		vdpauinfo
		powertop

		nix-output-monitor
	];

	fonts.packages = with pkgs;
	[
		google-fonts
	];

	programs.fish.enable = true;
}
