{ ... }:

{
  imports = [
    # PICK ONE!!! Since both module using different greeter, it's better to just pick one and omit the other
    # I'll be honest, I haven't check what happened if both module is activated, not even sure if it successed rebuild
    # ./desktop/umbriel.nix # Umbriel + Noctalia suite
    ./desktop/niri.nix # niri + duxlabs suite
  ];
  services = {
    libinput.enable = true;
    printing.enable = true;
  };
}
