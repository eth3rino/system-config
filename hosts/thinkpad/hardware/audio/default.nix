{ pkgs, inputs, ... }:

{
	# Don't remember what this was for. Check on wiki later.
	security.rtkit.enable = true;

	# Pipewire service for system audio.
	services.pipewire = {
		enable = true;
		pulse.enable = true;

		alsa.enable = true;
		alsa.support32Bit = true;

		jack.enable = true;
	};

	# Also check this.
	hardware.alsa.enablePersistence = true;
}
