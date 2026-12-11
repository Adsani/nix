# List of gtk themed app I use
{ pkgs, ... }:

{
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
