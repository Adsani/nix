# Lazyvim via symlink
{ createSymlink, ... }:
let
  dotsPath = "home-manager/modules/apps/lazyvim/config";
in
{
  programs.neovim = {
    enable = true;
    sideloadInitLua = true; # Prevent it to generate init.lua
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
  xdg.configFile.nvim.source = createSymlink "${dotsPath}";
}
