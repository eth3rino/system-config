{ inputs, pkgs, lib, ... }:

{
	imports = [
		inputs.nvf.homeManagerModules.default
	];

  
        programs.nvf = {
                enable = true;
                
                settings.vim = {
                        # Set global variables
                        globals = {
                                mapleader = " ";
                                maplocalleader = " ";
                        };

                        telescope = {
                                enable = true;
                                extensions = [{
                                        name = "fzf";
                                        packages = [pkgs.vimPlugins.telescope-fzf-native-nvim];
                                        setup = {fzf = {fuzzy = true;};};
                                }];
                        };
                        utility.yazi-nvim = {
                                enable = true;
                                mappings = {
                                        openYazi = "ee";
                                        openYaziDir = "ew";
                                        yaziToggle = "et";
                                };
                        };
                };
        };
}
