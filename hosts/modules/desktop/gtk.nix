{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # libadwaita design app
    loupe
    papers
    file-roller
    baobab
    papirus-icon-theme
    adwaita-icon-theme
    #zenity
  ];
}
