{ pkgs, ... }:

{
	powerManagement.enable = true;
	powerManagement.powertop.enable = true;
	powerManagement.cpuFreqGovernor = "schedutil";

	services.upower.enable = true;
	services.thermald.enable = true;

	services.tlp.enable = true;
	services.tlp.settings = {
		START_CHARGE_THRESH_BAT0 = 50;
		STOP_CHARGE_THRESH_BAT0 = 75;
		CPU_BOOST_ON_BAT = 0;
		PCIE_ASPM_ON_BAT = "powersupersave";
	};
}
