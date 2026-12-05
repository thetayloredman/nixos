{ inputs, ... }:
let
  inherit (inputs) secrets;
in
{
  flake.modules.nixos.secrets = { lib, config, ... }: {
    imports = [ inputs.agenix.nixosModules.default ];

    age.secrets = lib.mkMerge [
      (lib.mkIf (config.networking.hostName == "redwood") {
        redwood-wg-dc-privkey.file = "${secrets}/redwood-wg-dc-privkey.age";
        redwood-wg-dc-psk.file = "${secrets}/redwood-wg-dc-psk.age";
      })

      (lib.mkIf (config.networking.hostName == "borealis") {
        ops-passwd.file = "${secrets}/ops-passwd.age";
        borealis-wg-dc-privkey.file = "${secrets}/borealis-wg-dc-privkey.age";
        borealis-wg-dc-psk.file = "${secrets}/borealis-wg-dc-psk.age";
        borealis-cloudflare-acme.file = "${secrets}/borealis-cloudflare-acme.age";
        gatus-env.file = "${secrets}/gatus-env.age";
        pbs-password-hash.file = "${secrets}/pbs-password-hash.age";
        synapse-db-wal-archiver-pgpass = {
          file = "${secrets}/synapse-db-wal-archiver-pgpass.age";
          owner = "postgres";
          group = "postgres";
          mode = "0400";
        };
      })

      # hesdc-gatus
      (lib.mkIf (config.networking.hostName == "gatus") {
        gatus-env.file = "${secrets}/gatus-env.age";
      })
    ];

  };

  flake.modules.homeManager.secrets =
    { pkgs, ... }:
    let
      system = pkgs.stdenv.hostPlatform.system;
      agenix = inputs.agenix.packages.${system}.default;
    in
    {
      imports = [ inputs.agenix.homeManagerModules.default ];
      home.packages = [ agenix ];
    };
}
