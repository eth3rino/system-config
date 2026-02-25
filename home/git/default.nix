{ pkgs, ... }:

{
	programs.git = 
	{
		enable = true;
		userName = "eth3rino";
		userEmail = "elianmeaca@gmail.com";
		extraConfig =
		{
			pull.rebase = false;
			init.defaultBranch = "main";
			core.editor = "nvim";
		};
	};
}
