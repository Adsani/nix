# Not much here since I didnt't declare niri config in Nix that much
# The reason this exist is to tidying default home manager config
{ createSymlink, ... }:

let
  dotsPath = "home-manager/modules/desktop/wm/niri/config";
in
{
  xdg.configFile.niri.source = createSymlink "${dotsPath}";
}
