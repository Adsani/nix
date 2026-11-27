{ inputs, pkgs, ... }:

{
  imports = [
    inputs.umbriel.nixosModules.default
    ./gtk.nix
  ];

  programs = {
    umbriel.enable = true;
    dconf.enable = true;
    noctalia = {
      enable = true;
      recommendedServices = true;
    };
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
    displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor.size = 24;
        keyboard.layout = "us";
      };
      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Ice";
      };
    };
    libinput.enable = true;
    printing.enable = true;
    gnome.gnome-keyring.enable = true;
    upower.enable = true; # Required since battery icons sometimes missing
  };

  environment.systemPackages = with pkgs; [
    # XDG-desktop-portal-gnome
    nautilus
  ];

  # Binary caches so Noctalia/Umbriel don't compile locally
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" "https://umbriel.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
    ];
  };
}
