{ ... }:

{
  imports = [
    ./shell/dux-shell.nix
    ./wm/niri.nix
  ];
  # I forgot why this here, but I just let it be
  services = {
    libinput.enable = true;
    printing.enable = true;
  };
}
