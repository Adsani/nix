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
  # No config file this time since it use my terminal theme anyway
}
