{ pkgs, ... }:

{
  imports = [./umbriel.nix];
  services = {
    libinput.enable = true;
    printing.enable = true;
    upower.enable = true;
  };
}
