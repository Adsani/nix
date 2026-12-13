# Not much here since I didnt't declare niri config in Nix that much
# The reason this exist is to tidying default home manager config
{ config, settings, ... }:

{
  xdg.configFile.niri.source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/${settings.configPath}
    /home-manager/modules/desktop/wm/niri/config";
}
