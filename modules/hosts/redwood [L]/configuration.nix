{ inputs, ... }:
{
  flake.modules.nixos.redwood =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        profile-workstation
        inputs.nixos-hardware.nixosModules.msi-b550-a-pro
      ];

      networking.hostName = "redwood";
      time.timeZone = "America/Los_Angeles";

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.kernelPackages = pkgs.linuxPackages_latest;

      # d8:bb:c1:08:14:c3
      networking.interfaces.enp42s0.wakeOnLan.enable = true;

      # needed for working with tms-backup
      boot.supportedFilesystems = [ "ntfs" ];

      hardware.enableAllFirmware = true;

      users.users."logn" = {
        isNormalUser = true;
        description = "Logan Devine";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
        shell = pkgs.zsh;
      };
      home-manager.users.logn = {
        imports = [
          inputs.self.modules.homeManager.profile-workstation
        ];
        home.username = "logn";
        home.homeDirectory = "/home/logn";
      };

      system.stateVersion = "26.05";
    };
}
