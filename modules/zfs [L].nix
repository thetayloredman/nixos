{ ... }: {
  flake.modules.nixos.zfs = {
    boot.supportedFilesystems = [ "zfs" ];

    services.zfs.autoScrub = {
      enable = true;
      interval = "monthly";
      pools = [ ];
      randomizedDelaySec = "30min";
    };
  };
}
