# The most important module oat no doubt, right?
# A gaming essential need
# From https://wiki.nixos.org/wiki/Gaming
# Some launcher and proton are manage by flatpak (eg. Heroic and proton-cachyos via ProtonPlus)
{ pkgs, ... }:

{
  programs = {
    # Steam need `allowUnfree` set to true which declared at ./program.nix
    steam = {
      enable = true;
      protontricks.enable = true;
    };
    gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };
    gamescope = {
      enable = true;
      capSysNice = true;
    };
    gamemode = {
      enable = true;
      settings = {
        general.inhibit_screensaver = 0;
      };
    };
  };
  environment.systemPackages = with pkgs; [
    wineWow64Packages.stable
    winetricks
    steam-run
  ];
}
