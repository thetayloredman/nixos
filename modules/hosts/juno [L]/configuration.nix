{ inputs, ... }: {
  flake.modules.nixos.juno = {
    imports = with inputs.self.modules.nixos; [
      profile-server
      zfs
      inputs.nixos-hardware.nixosModules.common-cpu-intel
      inputs.nixos-hardware.nixosModules.common-pc-ssd
    ];

    networking.hostId = "1c44ed00";
    networking.hostName = "juno";
    time.timeZone = "America/Los_Angeles";

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    services.logind.settings.Login.HandleLidSwitch = "ignore";

    system.stateVersion = "26.05";
  };
}
