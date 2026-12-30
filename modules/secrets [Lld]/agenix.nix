{ inputs, ... }:
let
  secrets = "${inputs.self}/secrets";
in
{
  flake.modules.nixos.secrets = { lib, hostName, ... }: {
    imports = [ inputs.agenix.nixosModules.default ];

    age.secrets = lib.mkMerge [
      (lib.mkIf (hostName == "redwood") {
        redwood-wg-dc-privkey.file = "${secrets}/redwood-wg-dc-privkey.age";
        redwood-wg-dc-psk.file = "${secrets}/redwood-wg-dc-psk.age";
      })

      (lib.mkIf (hostName == "borealis") {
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

      (lib.mkIf (hostName == "juno") {
        ops-passwd.file = "${secrets}/ops-passwd.age";
        juno-wg-dc-privkey.file = "${secrets}/juno-wg-dc-privkey.age";
        juno-wg-dc-psk.file = "${secrets}/juno-wg-dc-psk.age";
      })

      # hesdc-gatus
      (lib.mkIf (hostName == "hesdc-gatus") {
        gatus-env.file = "${secrets}/gatus-env.age";
      })
    ];

  };

  flake.modules.homeManager.secrets =
    {
      lib,
      hostName,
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

      age.secrets = lib.mkMerge [
        (lib.mkIf (hostName == "macbook" || hostName == "redwood") {
          irc-hackint-sasl-password = {
            file = "${secrets}/irc-hackint-sasl-password.age";
            path = "${config.home.homeDirectory}/.secrets/irc-hackint-sasl-password";
          };

          irc-libera-sasl-password = {
            file = "${secrets}/irc-libera-sasl-password.age";
            path = "${config.home.homeDirectory}/.secrets/irc-libera-sasl-password";
          };
        })
      ];
    };
}
