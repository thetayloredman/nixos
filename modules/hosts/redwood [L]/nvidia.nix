{ ... }: {
  flake.modules.nixos.redwood = { config, ... }: {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.graphics.enable = true;
    hardware.nvidia = {
      open = false;
      modesetting.enable = true;
      powerManagement.enable = true;
      # mitigate https://github.com/NixOS/nixpkgs/issues/607411
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580.overrideAttrs (old: {
        postPatch = ''
          patch -d kernel -p1 < ${./patches/nvidia-580-linux-7.4.patch}
        '';
      });
    };
  };
}
