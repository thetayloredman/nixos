{ ... }: {
  flake.modules.nixos.redwood = { config, pkgs, ... }: {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.graphics.enable = true;
    hardware.nvidia = {
      open = false;
      modesetting.enable = true;
      powerManagement.enable = true;
      # mitigate https://github.com/NixOS/nixpkgs/issues/607411
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580.overrideAttrs (old: {
        postPatch =
          let
            nvidia-580-linux_7_4-patch = pkgs.fetchpatch {
              url = "https://raw.githubusercontent.com/CachyOS/kernel-patches/refs/heads/master/7.4/misc/nvidia-580xx/0003-Fix-build-on-Linux-7.4.patch";
              sha256 = "sha256-LUWvbuEdQ0kNEKhlhE3l5lDs9GSgKKpBcSerYuKDID8=";
            };
          in
          ''
            patch -d kernel -p1 < ${nvidia-580-linux_7_4-patch}
          '';
      });
    };
  };
}
