# Same reason as niri.nix
{ config, settings, ... }:

{
  xdg.configFiles.umbriel.source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/${settings.configPath}
    /home-manager/desktop/wm/umbriel/config";
}
