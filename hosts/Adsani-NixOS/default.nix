{ ... }:

{
  imports = [
    ./hardware-configuration.nix # copy yours from /etc/nixos/ here
    ../modules/default.nix
  ];
}
