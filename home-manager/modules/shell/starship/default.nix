{ config, settings, ... }:

{
  programs.starship = {
    enable = true;
    # configPath is relative to home directory `~`
    configPath = "./.config/starship/starship.toml"; # Place config at ~/.config/starhip/starship.toml
  };
  # Symlink the file from the repo to ~/.config
  xdg.configFile.starship.source =
  config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/${settings.configPath}
  /home-manager/modules/shell/starship/config";
}
