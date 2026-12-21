{
  flake.modules.nixos.boot =
    { lib, ... }:
    {
      hardware.enableRedistributableFirmware = true;
      nixpkgs.hostPlatform = "x86_64-linux";
      boot.loader.systemd-boot.enable = true;
      boot.loader.systemd-boot.configurationLimit = 10;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.loader.timeout = 1;
      zramSwap.enable = true;
      zramSwap.memoryPercent = 100;
      swapDevices = [
        {
          device = "/var/lib/swapfile";
          size = 16 * 1024;
        }
      ];
      systemd.user.settings.Manager.DefaultOOMPolicy = "continue";
      boot.kernel.sysctl."vm.swappiness" = 180;
      boot.kernel.sysctl."vm.page-cluster" = 0;
      hardware.bluetooth.enable = true;
      systemd.services.systemd-coredumpd.wantedBy = lib.mkForce [ ];
    };
}
