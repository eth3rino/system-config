{ ... }:

{
	hardware.cpu.intel.updateMicrocode = true;
	hardware.enableRedistributableFirmware = true;

	boot.kernelParams = [
		"intel_iommu=on"
		"mitigations=auto"
		"i915.enable_psr=1"
		"i915.enable_dc=2"
		"i915.enable_rc6=1"
		"i915.enable_fbc=1"
	];
}
