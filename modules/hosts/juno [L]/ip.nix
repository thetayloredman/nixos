{ ... }:
{
  flake.modules.nixos.juno = {
    networking = {
      useDHCP = false;
      interfaces.enp0s20f0u3c2.ipv4.addresses = [
        {
          address = "10.0.0.3";
          prefixLength = 24;
        }
      ];
      defaultGateway = {
        address = "10.0.0.1";
        interface = "enp0s20f0u3c2";
      };
    };
    networking.nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];
  };
}
