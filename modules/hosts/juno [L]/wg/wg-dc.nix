{ ... }: {
  flake.modules.nixos.juno = { config, ... }: {
    networking.wg-quick.interfaces.wg-dc = {
      autostart = true;

      address = [ "10.70.0.6/32" ];
      dns = [
        "10.65.0.2"
        "dc.zirco.dev"
      ];
      privateKeyFile = config.age.secrets.juno-wg-dc-privkey.path;

      peers = [
        {
          publicKey = "YEwRVsDA94ukNItNZWK2L1Sd+Ht/41Y3m8q2piORbW8=";
          presharedKeyFile = config.age.secrets.juno-wg-dc-psk.path;
          allowedIPs = [
            "10.65.0.0/16"
            "10.70.0.3/24"
          ];
          endpoint = "dc.zirco.dev:51820";
          persistentKeepalive = 25;
        }
      ];
    };
  };
}
