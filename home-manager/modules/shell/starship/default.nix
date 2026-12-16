{ config, createSymlink, ... }:

let
  dotsPath = "home-manager/modules/shell/starship/config";
in
{
  programs.starship = {
    enable = true;
    configPath = "${config.home.homeDirectory}/.config/starship/starship.toml"; # Place config at ~/.config/starhip/starship.toml
  };
  # Symlink the file from the repo to ~/.config
  xdg.configFile.starship.source = createSymlink "${dotsPath}";
}
