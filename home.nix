{ config, inputs, pkgs, ... }:

{

	imports = 
	[
		./home
	];



	home.username = "ether";
	home.homeDirectory = "/home/ether";

	home.stateVersion = "25.05";
}
