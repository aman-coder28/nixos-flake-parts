{ self, inputs, ... }: {
  flake.nixosConfigurations.zeamanuelMachine = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.zeamanuelMachineConfig
      self.nixosModules.Settings
      self.nixosModules.Services
      self.nixosModules.SysPackages
      self.nixosModules.Security
      ./_hardware.nix
      {
        nixpkgs.overlays = [
          inputs.helium-flake.overlays.default
        ];
      }
    ];
  };
}
