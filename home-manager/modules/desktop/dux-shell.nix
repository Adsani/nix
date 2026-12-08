{ inputs, pkgs, config, ... }:

{
  imports = [
    inputs.dux-shell.homeModules.dank-material-shell
    inputs.dfiles.homeModules.dux-files
  ];
  programs = {
    dux-files = {
      enable = true;
      systemd = {
        enable = true;
        target = "graphical-session.target";
        restartIfChanged = true;
      };
      portal = {
        enable = true;
        preferred = true;
        desktop = "niri";
      };
    };
    dank-material-shell = {
      enable = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
  home.packages = with pkgs; [ dux-gop ]; # I didn't add dux-calendar here since I use the flatpak version
  # Symlink the options from Dux settings
  # Compared to write it declaratively,
  # A change from the settings gui wouldn't result a "read only" error
  # Plus it also version control it as well
  # basically a built in nix version of stow
  xdg.configFile.dms.source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/config/dms";
}
