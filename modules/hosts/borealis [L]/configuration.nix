{ inputs, ... }: {
  flake.modules.nixos.borealis = {
    imports = with inputs.self.modules.nixos; [
      profile-server
      inputs.nixos-hardware.nixosModules.common-cpu-intel
      inputs.nixos-hardware.nixosModules.common-pc-ssd
    ];

    networking.hostId = "8425e349";
    networking.hostName = "borealis";
    time.timeZone = "America/Los_Angeles";

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.supportedFilesystems = [ "zfs" ];

    services.logind.settings.Login.HandleLidSwitch = "ignore";

    services.zfs.autoScrub = {
      enable = true;
      interval = "monthly";
      pools = [ ];
      randomizedDelaySec = "30min";
    };

    system.stateVersion = "26.05";
  };
}
