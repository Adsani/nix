{ config, ... }:

{
  home.sessionVariables = {
    STARSHIP_CONFIG = "${config.home.homeDirectory}/.config/starship/starship.toml";
  };
  programs.starship = {
    enable = true;
  };
  xdg.configFile.starship.source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/config/prompt";
}
