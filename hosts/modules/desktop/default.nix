{ ... }:

{
  imports = [
    ./dux-shell
    ./niri.nix
  ];
  services = {
    libinput.enable = true;
    printing.enable = true;
  };
}
