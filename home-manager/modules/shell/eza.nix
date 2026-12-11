{ config, ... }:

{
  home.sessionVariables = {
    EZA_CONFIG_DIR = "${config.home.homeDirectory}/.config/eza";
  };
  programs.eza = {
    enable = true;
    icons = "always";
    colors = "always";
    extraOptions = [ "--group-directories-first" "-1" ];
  };
  xdg.configFile.eza.source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/config/ls";
}
