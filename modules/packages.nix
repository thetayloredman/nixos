{ inputs, ... }: {
  perSystem = { pkgs, ... }: {
    packages.logmuks = pkgs.callPackage ../packages/logmuks/package.nix {
      gomuks-src = inputs.gomuks-src;
      twemoji-src = inputs.twemoji-src;
    };

    packages.gatus-config = pkgs.callPackage ../packages/gatus-config/package.nix { };

    packages.matrix-rig-cl = pkgs.callPackage ../packages/matrix-rig-cl/package.nix { };
  };
}
