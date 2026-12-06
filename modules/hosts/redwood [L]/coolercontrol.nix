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

        # CoolerControl fails calibration if fans fail to spin up by 50%, but redwood's front intake
        # fans need 60% PWM to spin up. Remove that dumb limit.
        nixpkgs.overlays = [
          (final: prev: {
            coolercontrol = prev.coolercontrol // {
              coolercontrold = prev.coolercontrol.coolercontrold.overrideAttrs (old: {
                patches = old.patches or [ ] ++ [ ./patches/coolercontrold-fix-calibration-min.patch ];
              });
            };
          })
        ];
      };
    };
}
