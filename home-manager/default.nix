{ settings, config, ... }:

# Variables
let
  dotfiles = "${config.home.homeDirectory}/nix/config";
  createSymlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    btop = "btop";
    fastfetch = "fastfetch";
    # fish = "fih";
    kitty = "kitty";
    lazygit = "lazygit";
    # eza = "ls";
    mpv = "mpv";
    nvim = "neovim";
    starship = "prompt";
    superfile = "superfile";
    umbriel = "umbriel";
  };
in

{
  imports = [
    ./modules/packages.nix

    ./modules/desktop/dux-shell.nix
    ./modules/desktop/niri.nix

    ./modules/shell/fish
    ./modules/shell/eza.nix
    ./modules/shell/git.nix
    ./modules/shell/starship.nix
    ./modules/shell/zoxide.nix
  ];

  home = {
    username = settings.username;
    homeDirectory = "/home/${settings.username}";
    stateVersion = "26.05";
  };
  # KDE Connect
  services = {
    kdeconnect.enable = true;
  };

  # Theming
  dconf.settings = {
    "org/gnome/desktop/default-applications/terminal".exec = "kitty";
    "org/gnome/desktop/interface".icon-theme = "papirus";
  };

  # All Regular config in ./config to symlink to ~/.config
  # IMPORTANT. DON'T USE programs.enable IF THE DEFAULT CONFIG IS NOT DECLARED WITH NIX
 xdg.configFile = builtins.mapAttrs (name: subpath:{
   source = createSymlink "${dotfiles}/${subpath}";
   recursive = true;
 }) configs;
}
