{ ... }:
let
  nixos = { pkgs, ... }: {
    users.users.frieren = {
      isNormalUser = true;
      shell = pkgs.zsh;
      # Having a user be in the "input" group has implications on security
      # Used for via +
      # https://github.com/savedra1/clipse#auto-paste
      extraGroups = [ "wheel" "networkmanager" "input" ];
      packages = with pkgs; [ ];
    };
    users.users.fern = {
      isNormalUser = true;
      shell = pkgs.zsh;
      # Having a user be in the "input" group has implications on security
      # Used for via +
      # https://github.com/savedra1/clipse#auto-paste
      extraGroups = [ "wheel" "networkmanager" "input" ];
      packages = with pkgs; [ ];
    };
  };
in
{
  flake.modules.nixos.base.imports = [ nixos ];
}
