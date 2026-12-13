{ config, settings, ... }:

{
  programs.btop.enable = true;
  xdg.configFile.btop.source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/${settings.configPath}
    /home-manager/modules/shell/btop/config";
}
