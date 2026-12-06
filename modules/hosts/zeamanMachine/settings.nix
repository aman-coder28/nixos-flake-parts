{ ... }: {
  flake.nixosModules.Settings = { ... }: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 5d";
    };

    # nix.optimise = {
      # automatic = true;
      # dates = "03:45";
    # };

     documentation = {
       enable = false;
       man.enable = false;
       info.enable = false;
       doc.enable = false;
       nixos.enable = false;
     };

    # systemd.services.NetworkManager-wait-online.enable = false;

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };

    environment.sessionVariables.PATH = [ "$HOME/.local/bin" ];

    system.stateVersion = "26.11";
  };
}
