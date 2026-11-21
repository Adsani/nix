{ inputs, pkgs, ... }:

{
  imports = [
    inputs.noctalia.nixosModules.default
    inputs.umbriel.nixosModules.default
  ];

  programs = {
    umbriel.enable = true;
    noctalia.enable = true;
    dconf.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome # Since I use Nautilus as GUI File manager, might as well use the portal
      xdg-desktop-portal-gtk
    ];
    config.umbriel = {
      default = [ "umbriel" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gnome" ];
      };
  };

  services.displayManager.noctalia-greeter = {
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
  services = {
    libinput.enable = true;
    printing.enable = true;
    gnome.gnome-keyring.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # Screen toolkit plugin
    slurp
    hyprpicker
    tesseract
    imagemagick
    zbar
    qrencode
    jq
    ffmpeg-full
    translate-shell

    # Wallpaper depth
    python314Packages.numpy
    python314Packages.pillow
    onnxruntime

    # XDG-desktop-portal-gnome
    nautilus

    # libadwaita design app
    loupe
    papers
    file-roller
    baobab
    papirus-icon-theme
    adwaita-icon-theme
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
