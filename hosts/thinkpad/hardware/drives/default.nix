{ lib, ... }:

{
	fileSystems."/" = {
		device = "/dev/disk/by-uuid/18e2d97a-d683-48ce-9d89-6c8a499457b9";
		fsType = "btrfs";
		options = lib.mkForce [
			"rw"
			"compress=zstd:1"
			"subvol=@"
			"noatime"
			"ssd"
			"discard=async"
			"space_cache=v2"
		];
	};

	fileSystems."/boot" = {
		device = "/dev/disk/by-uuid/994E-91E4";
		fsType = "vfat";
		options = [ "fmask=0077" "dmask=0077" ];
	};


	swapDevices = [
		{ device = "/dev/disk/by-uuid/b697d9cd-05de-4d00-9697-f5b010ed64c0"; }
	];

	# Don't know what these three do. Check out later.
	services.btrfs.autoScrub.enable = true;
	services.btrfs.autoScrub.interval = "weekly";

	services.fstrim.enable = true;
}


