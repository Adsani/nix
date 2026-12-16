# Same reason as niri.nix
{ createSymlink, ... }:

let
  dotsPath = "home-manager/desktop/wm/umbriel/config";
in
{
  xdg.configFiles.umbriel.source = createSymlink "${dotsPath}";
}
