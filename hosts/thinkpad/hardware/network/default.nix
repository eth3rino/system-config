{ ... }:

{
	networking.networkmanager.enable = true;
	networking.networkmanager.wifi.powersave = true;

	networking.dhcpcd.enable = false;
	networking.useDHCP = false;
	networking.useNetworkd = false;

	systemd.services.NetworkManager-wait-online.enable = false;
}
