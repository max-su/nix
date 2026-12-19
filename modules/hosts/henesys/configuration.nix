# Configuration file for my 2025 machine, B650E PG-ITX WiFi, 9800X3D + 5070TI
{
  config,
  inputs,
  ...
}:
{
  flake.modules.nixos."hosts/henesys" =
    {
      pkgs,
      ...
    }:
    {
      imports = [
        ./_hardware-configuration.nix
        config.flake.modules.nixos.base
        # Only enable if ssh key is set up for max-su, private repo
        # config.flake.modules.nixos.codelia-font
      ];

      # Connect Android device
      services.gvfs.enable = true;
      services.udev.packages = [ pkgs.libmtp ];

      networking.firewall.allowedTCPPorts = [ 53317 ];
      networking.firewall.allowedUDPPorts = [ 53317 ];

      networking.hostName = "henesys";
      # This records the on-disk schema from the original installation. Do not
      # bump it when updating nixpkgs; only change it for a deliberate reinstall.
      system.stateVersion = "26.11";
      custom.autologinUser = "fern";

      # Bootloader + Kernel
      boot = {
        loader = {
          systemd-boot.enable = false;
          limine.enable = true;
          efi.canTouchEfiVariables = false;
        };
        kernelPackages = pkgs.linuxPackages_latest;
      };

      # s2idle + lid suspend
      boot.kernelParams = [ "mem_sleep_default=s2idle" ];

      services.logind.settings.Login = {
        HandleLidSwitch = "suspend";
        HandleLidSwitchExternalPower = "suspend";
        HandleLidSwitchDocked = "ignore";
      };

      powerManagement.enable = true;
      services.power-profiles-daemon.enable = true;
      services.fwupd.enable = true;
      services.upower.enable = true;
    };

  flake.nixosConfigurations.henesys = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      config.flake.modules.nixos."hosts/henesys"
      inputs.home-manager.nixosModules.home-manager
      inputs.vicinae.nixosModules.default
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs; };
          users.fern = {
            imports = [
              config.flake.modules.homeManager.fern
              # No external monitor
              # config.flake.modules.homeManager.henesys-monitors
              # Noctalia wallpapert
              config.flake.modules.homeManager.henesys-wallpaper
            ];
          };
        };
      }
    ];
  };
}
