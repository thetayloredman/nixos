{ ... }: {
  flake.modules.nixos.redwood =
    { config, ... }:
    {
      config = {
        programs.coolercontrol.enable = true;

        # https://github.com/NixOS/nixos-hardware/pull/2151
        boot.blacklistedKernelModules = [ "nct6683" ];
        boot.extraModulePackages = [
          config.boot.kernelPackages.nct6687d
        ];
        boot.kernelModules = [ "nct6687" ];
      };
    };
}
