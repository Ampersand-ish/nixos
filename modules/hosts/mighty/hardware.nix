# Hardware facts for mighty (ROG Strix B860-I Gaming WiFi, LGA1851 Core Ultra, RX 9070 XT).
# Re-check boot.initrd.availableKernelModules against nixos-generate-config after the first install.
{ inputs, ... }:
{
  flake.modules.nixos.mighty-hardware =
    { lib, ... }:
    {
      imports = with inputs.nixos-hardware.nixosModules; [
        common-cpu-intel-cpu-only # iGPU stays out of the way of the RX 9070 XT
        common-gpu-amd
        common-pc-ssd
      ];
      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      boot.initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "ahci"
        "thunderbolt"
        "usb_storage"
        "usbhid"
        "sd_mod"
      ];
      boot.kernelModules = [
        "kvm-intel"
        "uinput"
        "i2c-dev"
        "nct6775" # Super I/O sensors/fans (NCT6799D on this board), for CoolerControl
      ];
      hardware.cpu.intel.updateMicrocode = true;

      # RX 9070 XT: lock VRAM clock (MCLK) to the top level (5 = 1258 MHz).
      # On kernel 7.3.x, MCLK level changes blank the monitor for ~2 s at 3840x2160@240
      # over HDMI FRL (vblank ~347 us is too short for the switch). Core clock stays dynamic.
      # Remove when a kernel fixes it: test with `auto` and log pp_dpm_mclk during video playback.
      services.udev.extraRules = ''
        ACTION=="add", SUBSYSTEM=="drm", KERNEL=="card[0-9]", DRIVERS=="amdgpu", ATTRS{vendor}=="0x1002", ATTRS{device}=="0x7550", ATTR{device/power_dpm_force_performance_level}="manual", ATTR{device/pp_dpm_mclk}="5"
      '';
    };
}
