{ ... }:

{
  imports = [
    ./shell/dux-shell.nix
    ./wm/niri # or
    # ./wm/umbriel
    ./gtk.nix # Theming
  ];
}
