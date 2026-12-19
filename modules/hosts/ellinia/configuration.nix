# Configuration file for my 2025 machine, B650E PG-ITX WiFi, 9800X3D + 5070TI
{
  config,
  inputs,
  ...
}:
{
  flake.modules.nixos."hosts/ellinia" =
    {
      pkgs,
      ...
    }:
    {
      imports = [
        ./_hardware-configuration.nix
        config.flake.modules.nixos.base
        config.flake.modules.nixos.nvidia
        config.flake.modules.nixos.hyprland-suspend-fix-nvidia
        config.flake.modules.nixos.gaming
        # Only enable if ssh key is set up for max-su, private repo
        config.flake.modules.nixos.codelia-font
      ];

      # Connect Android device
      services.gvfs.enable = true;
      services.udev.packages = [ pkgs.libmtp ];

      networking.firewall.allowedTCPPorts = [ 53317 ];
      networking.firewall.allowedUDPPorts = [ 53317 ];

      networking.hostName = "ellinia";
      # This records the on-disk schema from the original installation. Do not
      # bump it when updating nixpkgs; only change it for a deliberate reinstall.
      system.stateVersion = "26.05";

      custom.autologinUser = "frieren";
      # Bootloader + Kernel
      boot = {
        loader = {
          systemd-boot.enable = false;
          limine.enable = true;
          efi.canTouchEfiVariables = false;
        };
        kernelPackages = pkgs.linuxPackages_latest;
      };
    };

  flake.nixosConfigurations.ellinia = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      config.flake.modules.nixos."hosts/ellinia"
      inputs.home-manager.nixosModules.home-manager
      inputs.vicinae.nixosModules.default
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs; };
          users.frieren = {
            imports = [
              config.flake.modules.homeManager.frieren
              # hyprland
              config.flake.modules.homeManager.ellinia-monitors
              # noctalia
              config.flake.modules.homeManager.ellinia-wallpaper
              config.flake.modules.homeManager.gaming
              # Music player unneeded on laptop
              config.flake.modules.homeManager.rmpc
            ];
          };
        };
      }
    ];
  };
}
