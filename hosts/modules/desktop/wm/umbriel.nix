# Old config. May not working
# Umbriel + Noctalia
{ inputs, pkgs, ... }:

{
  imports = [
    inputs.umbriel.nixosModules.default
    ./noctalia.nix # NOTE: Dux shell doesn't fully support Umbriel, especially the greeter since there's no Umbriel in compositor.name
  ];

  programs = {
    umbriel.enable = true;
    dconf.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome # Since I use Nautilus as GUI File manager, might as well use one for the portal
      xdg-desktop-portal-gtk
    ];
    config.umbriel = {
      default = [ "umbriel" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gnome" ];
      };
  };

  services = {
    gnome.gnome-keyring.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # XDG-desktop-portal-gnome
    nautilus
  ];

  # Binary caches so Noctalia/Umbriel don't compile locally
  nix.settings = {
    extra-substituters = [ "https://umbriel.cachix.org" ];
    extra-trusted-public-keys = [
      "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
    ];
  };
}
