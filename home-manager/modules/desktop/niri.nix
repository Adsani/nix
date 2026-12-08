# Not much here since I didnt't declare niri config in Nix that much
# The reason this exist is to tidying default home manager config
{ config, ... }:

{
  xdg.configFile.niri.source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/config/niri";
}
