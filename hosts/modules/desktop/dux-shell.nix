# A system wide package for duxlabs projects
# Other config is at home-manager modules
{ config, ... }:

{
  # Dux calendar is currently only at nixpkgs and not on home-manager
  programs.dux-calendar = {
    enable = true;
    systemd = {
      enable = true;
      restartIfChanged = true;
    };
  };
  services = {
    # Can't install greeter on home manager mate
    displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri"; # Only support niri, hyprland, sway, mangowc, miracle-wm, and labwc
      configHome = "${config.home.homeDirectory}";
      logs = {
        save = true;
        path = "/tmp/dux-greeter.log";
      };
    };
    accounts-daemon.enable = true;
    power-profiles-daemon.enable = true; # default power profile manager
    upower.enable = true; # Fix battery icons missing
  };
}
