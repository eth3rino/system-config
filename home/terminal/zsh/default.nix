{ pkgs, ... }:

{
	programs.zsh = {
		enable = true;
		package = pkgs.zsh;
	#	autocd = true;
	#	cdpath = true;
	};
}

