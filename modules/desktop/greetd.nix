{
  flake.modules.nixos.base =
    { config, lib, pkgs, ... }:
    {
      options.custom.autologinUser = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = "User to log in automatically via greetd.";
      };

      config.services.greetd = {
        enable = true;
        settings = {
          default_session.command = "${pkgs.noctalia-greeter}/bin/noctalia-greeter";
          initial_session = lib.mkIf (config.custom.autologinUser != null) {
            user = config.custom.autologinUser;
            command = "uwsm start -eD Hyprland start-hyprland";
          };
        };
      };
    };
}
