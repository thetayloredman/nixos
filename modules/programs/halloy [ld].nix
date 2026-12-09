{ ... }: {
  flake.modules.homeManager.halloy = { config, ... }: {
    programs.halloy = {
      enable = true;
      settings = {
        servers.Hackint = {
          server = "irc.hackint.org";
          use_tls = true;
          nickname = "LogN";
          channels = [
            "#dn42"
            "#dn42-peering"
          ];
          sasl.plain.username = "LogN";
          sasl.plain.password_file = config.age.secrets.irc-hackint-sasl-password.path;
        };
      };
    };
  };
}
