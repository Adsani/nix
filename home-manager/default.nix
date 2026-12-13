{ settings, config, ... }:

# Variables
let
  dotfiles = "${config.home.homeDirectory}/${settings.configPath}/config";
  createSymlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    btop = "btop";
    fastfetch = "fastfetch";
    kitty = "kitty";
    lazygit = "lazygit";
    mpv = "mpv";
    nvim = "neovim";
    superfile = "superfile";
    umbriel = "umbriel";
  };
in

{
  imports = [
    ./modules/desktop

    ./modules/shell/btop
    ./modules/shell/fish
    ./modules/shell/starship
    ./modules/shell/eza.nix
    ./modules/shell/git.nix
    ./modules/shell/zoxide.nix

    ./modules/packages.nix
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

  # All Regular config in ./config to symlink to ~/.config
  # IMPORTANT. DON'T USE programs.enable IF THE DEFAULT CONFIG IS NOT DECLARED WITH NIX
 xdg.configFile = builtins.mapAttrs (name: subpath:{
   source = createSymlink "${dotfiles}/${subpath}";
   recursive = true;
 }) configs;
}
