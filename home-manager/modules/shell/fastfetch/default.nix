{ createSymlink, ... }:
let
  dotsPath = "home-manager/modules/shell/fastfetch/config";
in
{
  programs.fastfetch.enable = true;
  xdg.configFile.fastfetch.source = createSymlink "${dotsPath}";
}
