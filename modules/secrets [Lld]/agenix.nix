{ inputs, ... }:
let
  secrets = "${inputs.self}/secrets";
in
{
  flake.modules.nixos.secrets = {
    imports = [ inputs.agenix.nixosModules.default ];
  };

  flake.modules.homeManager.secrets =
    {
      config,
      pkgs,
      ...
    }:
    let
      system = pkgs.stdenv.hostPlatform.system;
      agenix = inputs.agenix.packages.${system}.default;
    in
    {
      imports = [ inputs.agenix.homeManagerModules.default ];
      home.packages = [ agenix ];

      age.identityPaths = [
        "${config.home.homeDirectory}/.ssh/agenix_home_ed25519"
      ];
    };
}
