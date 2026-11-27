{ pkgs, ... }:

{
  imports = [ ./gtk.nix ];
  programs.niri.enable = true;
  services = {
    # Despite I use dux-greeter here, Dux shell is not implemented here
    # Instead, it use home manager in home/desktop/dms.nix in the root of the repo
    displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri";
      configHome = "/home/adsani";
      logs = {
        save = true;
        path = "/tmp/dux-greeter.log";
      };
    };
    gnome.gnome-keyring.enable = true;
    power-profiles-daemon.enable = true;
    accounts-daemon.enable = true;
    upower.enable = true;
  };
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];
    # config.niri = {
    #   default = [ "gtk" "gnome" ]; # Gnome as a fallback
    #   "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ]; # or "gnome" if you want to use Nautilus
    # };
  };
  security.polkit.enable = true;
  environment.systemPackages = with pkgs; [
    xwayland-satellite
    # nautilus # required if File chooser is "gnome"
  ];
}
