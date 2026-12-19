{ ... }:
let
  nixos = {
    programs.zsh.enable = true;
  };
  homeManager = { config, ... }: {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {
        ll = "eza -l --icons --git";
        la = "eza -la --icons --git";
        lt = "eza --tree --icons";
        ga = "git add";
        gc = "git commit";
        gd = "git diff";
        gp = "git push";
        gpp = "git pull";
        gs = "git status";
        pbcopy = "wl-copy";
        lc = "mv ~/Downloads/lc.pdf";
        mkd = "mkdir \"$(date +%F)\" && cd \"$(date +%F)\"";
        upnote = "nix-shell -p appimage-run --run \"appimage-run ~/.appimages/UpNote.AppImage\"";
        wp = "noctalia msg panel-toggle wallpaper";

      };
      initContent = ''
        eval "$(jump shell)"
      '';
      history = {
        size = 10000;
        path = "${config.home.homeDirectory}/.zsh_history";
        ignoreAllDups = true;
      };
    };
  };
in
{
  flake.modules.nixos.base.imports = [ nixos ];
  flake.modules.homeManager.frieren.imports = [ homeManager ];
  flake.modules.homeManager.fern.imports = [ homeManager ];
}
