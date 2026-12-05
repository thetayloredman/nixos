{ inputs, ... }:
{
  flake.modules.nixos.redwood =
    { pkgs, ... }:
    let
      linuxPackages = pkgs.linuxPackages_latest;
    in
    {
      imports = with inputs.self.modules.nixos; [
        profile-workstation
        inputs.nixos-hardware.nixosModules.msi-b550-a-pro
      ];

      networking.hostName = "redwood";
      time.timeZone = "America/Los_Angeles";

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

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
      };

      programs.coolercontrol.enable = true;
      boot.kernelPackages = linuxPackages;
      # https://github.com/NixOS/nixos-hardware/pull/2151
      boot.blacklistedKernelModules = [ "nct6683" ];
      boot.extraModulePackages = [
        linuxPackages.nct6687d
      ];
      boot.kernelModules = [ "nct6687" ];

      system.stateVersion = "26.05";
    };
}
