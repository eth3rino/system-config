{ config, lib, pkgs, inputs, ... }:
let
	agsPkgs = inputs.ags.packages.${pkgs.system};
in
{
	imports =
	[
		inputs.ags.homeManagerModules.default
	];

	programs.ags = 
	{
		enable = true;

		# symlink to ~/.config/ags
	#	configDir = ./config;

		# additional packages and execs to add to gjs' runtime
		extraPackages = with pkgs;
		[
			agsPkgs.hyprland
			agsPkgs.mpris
			agsPkgs.cava
			agsPkgs.wireplumber
			agsPkgs.tray
			agsPkgs.notifd
			agsPkgs.auth
			agsPkgs.network
			agsPkgs.astal3
			agsPkgs.battery
			agsPkgs.bluetooth
			agsPkgs.powerprofiles
			agsPkgs.greet

			fzf
		];
	};
}
