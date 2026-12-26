# fix https://github.com/NixOS/nixpkgs/issues/607411 using an overlay to the fix PR:
# https://github.com/NixOS/nixpkgs/pull/607425

{ inputs, ... }: {
  flake-file.inputs.nixpkgs-fix-607411.url = "github:Kiskae/nixpkgs/nvidia/580.196.11";

  flake.modules.nixos.redwood =
    let
      fixpkgs = import inputs.nixpkgs-fix-607411 {
        config.allowUnfree = true;
        system = "x86_64-linux";
      };
    in
    {
      nixpkgs.overlays = [
        (final: prev: {
          linuxPackages_7_4 = prev.linuxPackages_7_4.extend (
            finalKernel: prevKernel: {
              nvidiaPackages = prevKernel.nvidiaPackages // {
                legacy_580 = fixpkgs.linuxPackages_7_4.nvidiaPackages.legacy_580;
              };
            }
          );

          linuxPackages_latest = final.linuxPackages_7_4;
        })
      ];
    };
}
