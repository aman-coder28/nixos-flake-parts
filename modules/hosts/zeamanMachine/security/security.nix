{ ... }: {
  flake.nixosModules.Security = { ... }: {
    networking.firewall = {
      enable = true;
      allowedTCPPorts = [
        3000
        5432
        3306
        8000
      ];
      allowedTCPPortRanges = [
        # KDE Connect
        {
          from = 1714;
          to = 1764;
        }
      ];
      allowedUDPPortRanges = [
        # KDE Connect
        {
          from = 1714;
          to = 1764;
        }
      ];
      logRefusedConnections = true;
    };

    security.sudo = {
      enable = true;
      wheelNeedsPassword = true;
      execWheelOnly = true;
    };

    # boot.loader.systemd-boot.editor = false;
  };
}
