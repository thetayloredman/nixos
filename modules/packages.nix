{ inputs, ... }: {
  perSystem =
    { pkgs, ... }:
    let
      inherit (pkgs) callPackage;
    in
    {
      packages = {
        # keep-sorted start block=yes sticky_comments=yes ignore_prefixes=#
        gatus-config = callPackage ../packages/gatus-config/package.nix { };
        logmuks = callPackage ../packages/logmuks/package.nix {
          gomuks-src = inputs.gomuks-src;
          twemoji-src = inputs.twemoji-src;
        };
        matrix-rig-cl = callPackage ../packages/matrix-rig-cl/package.nix { };
        # keep-sorted end
      };
    };
}
