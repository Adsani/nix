# List of gtk themed app I use
{ pkgs, ... }:

{
  # Theming
  dconf.settings = {
    "org/gnome/desktop/default-applications/terminal".exec = "kitty";
    "org/gnome/desktop/interface".icon-theme = "papirus";
  };

  home.packages = with pkgs; [
    # libadwaita design app
    loupe
    papers
    file-roller
    baobab
    papirus-icon-theme
    adwaita-icon-theme
  ];
}
