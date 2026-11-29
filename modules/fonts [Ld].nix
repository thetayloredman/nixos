{ ... }: {
  flake.modules.nixos.fonts = { pkgs, lib, ... }: {
    fonts.packages = with pkgs; [ powerline-fonts ];

    fonts.fontconfig.enable = true;
  };

  flake.modules.homeManager.fonts = { pkgs, lib, ... }: {
    config = lib.mkIf pkgs.stdenv.isDarwin {
      home.packages = with pkgs; [ powerline-fonts ];

      fonts.fontconfig.enable = true;
    };
  };
}
