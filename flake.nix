{
	description = "Main system flake";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
		nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

		# Niri - Scrollable Window Manager
		niri = {
			url = "github:sodiboo/niri-flake";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nvf = {
			url = "github:NotAShelf/nvf";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		# Swww - Wallpaper utility for wayland
	#	swww.url = "github:LGFae/swww";


		# Aylur's GTK Shell
	#	ags.url = "github:aylur/ags";
	#	astal.url = "github:aylur/astal";
		

		# Zen Browser - minimalistic firefox fork
		zen-browser.url = "github:youwen5/zen-browser-flake";


		# Home Manager
		home-manager = {
			url = "github:nix-community/home-manager/release-25.05";
			# The 'follows' keyword in inputs is used for inheritance.
			# Here, 'inputs.nixpkgs' of home-manager is kept consistent with the 'inputs.nixpkgs' of the current flake.
			# This is to avoid problems caused by inconsistent versions of nixpkgs.
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, niri, nvf, ... }@inputs:
	let 
		system = "x86_64-linux";

		username = "ether";

		pkgs = import nixpkgs {
			inherit system;
			config.allowUnfree = true;
		};

		unstable = import nixpkgs-unstable {
			inherit system;
			config.allowUnfree = true;
		};
	in 
	{
		nixosConfigurations = {
			thinkpad = nixpkgs.lib.nixosSystem {
				specialArgs = { inherit 
					system
					username
					unstable
					inputs;
				};
			#	nixpkgs.overlays = [ niri.overlays.default ]; 				

				modules = [
					./hosts/thinkpad/configuration.nix

					{nixpkgs.overlays = [niri.overlays.niri];}
					niri.nixosModules.niri					
					home-manager.nixosModules.home-manager {
						home-manager = {
							useGlobalPkgs = true;
							useUserPackages = true;
							users.ether = {
								imports = [
									./home.nix	
								];
							};
							backupFileExtension = "backup";
							extraSpecialArgs = { inherit
								inputs
								pkgs
								unstable;
							};
						};
					}
				];
			};
		};
	};
}
