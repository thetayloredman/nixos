{ self, ... }: {
  flake.modules.homeManager.halloy = { config, ... }: {
    age.secrets = {
      irc-hackint-sasl-password = {
        file = "${self}/secrets/irc-hackint-sasl-password.age";
        path = "${config.home.homeDirectory}/.secrets/irc-hackint-sasl-password";
      };
      irc-libera-sasl-password = {
        file = "${self}/secrets/irc-libera-sasl-password.age";
        path = "${config.home.homeDirectory}/.secrets/irc-libera-sasl-password";
      };
    };

    programs.halloy = {
      enable = true;
      settings = {
        servers = {
          Hackint = {
            server = "irc.hackint.org";
            use_tls = true;
            nickname = "LogN";
            channels = [
              "#hackint"
              "#dn42"
              "#dn42-peering"
              "#dn42-social"
            ];
            sasl.plain = {
              username = "LogN";
              password_file = config.age.secrets.irc-hackint-sasl-password.path;
            };
            max_connection_attempts = 1;
          };

          Libera = {
            server = "irc.libera.chat";
            use_tls = true;
            nickname = "LogN";
            channels = [
              "#linux"
              "#libera"
              "##chat"
              "#nixos"
              "#git"
            ];
            sasl.plain = {
              username = "LogN";
              password_file = config.age.secrets.irc-libera-sasl-password.path;
            };
            max_connection_attempts = 1;
          };
        };
      };
    };
  };
}
