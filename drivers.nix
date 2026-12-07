{ config, pkgs, ... }:

{

  # Drivers
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = false;
    branch = "legacy_580";
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    nvidiaSettings = true;
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
  };

  boot.kernelModules = [
    "nvidia" "nvidia_uvm" "nvidia_modeset" "nvidia_drm"
  ];

  hardware.graphics.enable = true;

  #boot.extraModprobeConfig = ''
  #  options nvidia NVreg_RegistryDwords="PerfLevelSrc=0x2222"
  #'';

}
