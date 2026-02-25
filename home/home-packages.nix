{ inputs, pkgs, ... }:

{
	home.packages = with pkgs;
	[
		# Terminal and CLI
		foot
		httpie	
		fastfetch
		p7zip
		qimgv

		btop # System monitor
		iotop # I/O monitor

		# Design
		inkscape
		krita
		upscaler

		# Wayland utilities
		wl-clipboard
		xdg-utils
		xdg-desktop-portal-gtk

		## AGS and Dependencies
#		inputs.astal.packages.${system}.default
#		# GTK middleware and others
#		gobject-introspection
#		libadwaita
#		glib
#		gjs
#		# Libraries for modules
		libappindicator	# tray
		libdbusmenu	# tray
		libnotify	# notifications
		playerctl	# media control (MPRIS)
#		light		# brightness control
		# portal for useful stuff
		xdg-desktop-portal


		# Zen Browser flake (firefox fork)
		inputs.zen-browser.packages."${pkgs.system}".default

		# Swww - Wayland wallpaper utility
#		inputs.swww.packages."${pkgs.system}".swww

		# GTK
		gtk3
		gtk4
		nwg-look

		# Streaming and watching
#		spotify
#		stremio

		# Notes
		joplin
		
		# Sadly
	google-chrome
	];
}
