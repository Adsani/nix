{ pkgs, ... }:

{
  programs.niri.enable = true;
  services = {
    gnome.gnome-keyring.enable = true;
    power-profiles-daemon.enable = true;
    accounts-daemon.enable = true;
    upower.enable = true;
  };
  # Portal here is to enable some required portal
  # Portal config is at shell configuration
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];
  };
  security.polkit.enable = true;
  environment.systemPackages = with pkgs; [
    xwayland-satellite # xwayland support
    # nautilus # Not really required if shell has its own portal file chooser
  ];
}
