{ ... }: {
  flake.nixosModules.SysPackages = { pkgs, ... }: {
    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
      enableBashIntegration = true;
    };
    programs.atuin = {
      enable = true;
      enableFishIntegration = true;
      enableBashIntegration = true;
    };

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    # programs.direnv = {
      # enable = true;
      # nix-direnv.enable = true;
    # };

    programs.git = {
      enable = true;
      config = {
        credential.helper = "manager";
        credential.credentialStore = "cache";
      };
    };

    programs.starship.enable = true;
    programs.nix-ld.enable = true;
    programs.kdeconnect.enable = true;

    environment.shellAliases = {
      pn = "pnpm";
      pni = "pnpm install";
      pnx = "pnpm dlx";
    };

    environment.systemPackages = with pkgs; [
      kitty
      alacritty
      git
      gh
      git-credential-manager
      forgejo-cli
      nodejs_latest
      pnpm
      gcc
      ccls
      jdk25
      go
      gopls

      bat
      eza
      atuin
      nixd
      nil
      devenv
      fzf
      ripgrep
      nixfmt
      nixfmt-tree

      hyprpicker
      hyprland-qt-support
      hyprland-qtutils
      hypridle
      # noctalia
      noctalia-greeter

      quickshell
      qt6.qtdeclarative
      qt6.qtmultimedia
      qt5.qtgraphicaleffects
      qt6.qtsvg
      qt6.qt5compat

      xwayland-satellite
      mate-polkit
      nwg-look
      pavucontrol
      wl-clipboard
      cliphist
      pamixer
      brightnessctl
      btop
      keyd

      apple-cursor
      libnotify
      playerctl
      fastfetch
      grim
      slurp
      swappy
      cava

      proton-vpn
      transmission_4-gtk
      resources
      peazip
      vlc
      gparted
      xhost
      emojify
      gnome-mahjongg
      localsend
      refine
      brave
 
      proton-vpn
      proton-pass
      resources
      amberol
      gpu-screen-recorder
      clamav
      clamtk
      emojify

      helium
      libreoffice
    ];

    fonts.packages = with pkgs; [
      jetbrains-mono
      fira-code
      fira-code-symbols
      inter
      roboto
      roboto-mono
    ];
  };
}
