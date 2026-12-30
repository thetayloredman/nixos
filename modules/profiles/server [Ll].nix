{ inputs, ... }: {
  flake.modules.nixos.profile-server = {
    imports = with inputs.self.modules.nixos; [
      profile-server-minimal

      home-manager
      zram
      shell
      theming
    ];

    networking.networkmanager.enable = true;
    services.resolved.enable = true;
    networking.useNetworkd = true;
  };

  flake.modules.homeManager.profile-server = {
    imports = with inputs.self.modules.homeManager; [
      home-linux
    ];
  };
}
