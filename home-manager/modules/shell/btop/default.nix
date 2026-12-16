{ createSymlink, ... }:

let
  dotsPath = "home-manager/modules/shell/btop/config";
in
{
  programs.btop.enable = true;
  xdg.configFile.btop.source = createSymlink "${dotsPath}";
}
