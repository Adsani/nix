{ createSymlink, ... }:

let
  dotsPath = "home-manager/modules/apps/kitty/config";
in
{
  programs.kitty.enable = true;
  # I decided to just symlink it rather than write it on nix
  # It's because Dux shell generate a color for it
  # And I'm afraid it won't do that since nix store is read only
  xdg.configFile.kitty.source = createSymlink "${dotsPath}";
  xdg.configFile."kitty/kitty.conf".enable = false;
}
