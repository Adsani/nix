{ createSymlink, ... }:
let
  dotsPath = "/home-manager/modules/shell/fasfetch/config";
in
{
  programs.fastfetch.enable = true;
  xdg.configFiles.fastfetch.source = createSymlink "${dotsPath}";
}
