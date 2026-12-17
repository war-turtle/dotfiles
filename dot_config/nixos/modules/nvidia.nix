{config, pkgs, ...}:
{
  # defines the video drivers to use
  # for offload mode (which means to use iGPU always and dGPU only when the user specifies) we also need modesetting drivers
  services.xserver.videoDrivers = [
    "modesetting"  # example for Intel iGPU; use "amdgpu" here instead if your iGPU is AMD
    "nvidia"
  ];
  
  # switcheroo shows an option in GNOME GUI to run applications using dGPU
  services.switcherooControl.enable = true;
  hardware.graphics.enable = true;
  # option to use open source nvidia drivers
  hardware.nvidia.open = true;

  # see nvidia documentation in NixOS page
  hardware.nvidia.prime = {
    offload = {
      # to enable offload mode
      enable = true;
      # to install nvidia-offload cli
      enableOffloadCmd = true;
    };
    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";
  };

  # enabling power management for nvidia gpu this helps gpu deal with vram during power state change
  # so that external display doesn't freeze after laptop suspend
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    # Only enable finegrained if you have a Turing (GTX 16xx / RTX 20xx) or newer GPU:
    powerManagement.finegrained = true;
  };

  # Mount /tmp in RAM
  boot.tmp.useTmpfs = true;

  # Optional: Adjust the maximum size (defaults to "50%" of your total RAM)
  boot.tmp.tmpfsSize = "50%";

  # during suspend save the vram into /tmp (which is mounted in the ram)
  # this helps reduce the writes to ssd
  # but this will also result in external display not working 
  # if vram data exceeds empty ram left (which is not true in my case)
  boot.kernelParams = [
    "nvidia.NVreg_TemporaryFilePath=/tmp"
  ];
}