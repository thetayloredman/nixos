{ self, ... }: {
  flake.modules.nixos.borealis = { config, ... }: {
    age.secrets.borealis-wg-dc-privkey = {
      file = "${self}/secrets/borealis-wg-dc-privkey.age";
      owner = "systemd-network";
    };
    age.secrets.borealis-wg-dc-psk = {
      file = "${self}/secrets/borealis-wg-dc-psk.age";
      owner = "systemd-network";
    };

    systemd.network = {
      netdevs."50-wg-dc" = {
        netdevConfig = {
          Name = "wg-dc";
          Kind = "wireguard";
        };

        wireguardConfig = {
          PrivateKeyFile = config.age.secrets.borealis-wg-dc-privkey.path;
          RouteTable = "main";
        };

        wireguardPeers = [
          {
            PublicKey = "YEwRVsDA94ukNItNZWK2L1Sd+Ht/41Y3m8q2piORbW8=";
            PresharedKeyFile = config.age.secrets.borealis-wg-dc-psk.path;
            AllowedIPs = [
              "10.65.0.0/16"
              "10.70.0.0/24"
            ];
            Endpoint = "hesdc.zirco.dev:51820";
            PersistentKeepalive = 25;
          }
        ];
      };

      networks."50-wg-dc" = {
        matchConfig.Name = "wg-dc";
        address = [ "10.70.0.5/32" ];

        linkConfig.ActivationPolicy = "up";
        dns = [
          "10.65.0.2"
          "10.65.0.3"
        ];
        domains = [ "~dc.zirco.dev" ];
      };
    };
  };
}
