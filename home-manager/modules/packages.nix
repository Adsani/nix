{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # TUI Apps
    neovim
    superfile
    btop

    # CLI Apps
    fd
    fzf
    bat
    ripgrep
    tldr
    figlet
    tree
    rustup

    # Others
    nil
    nixpkgs-fmt

    goverlay
    mangojuice
    vesktop
    python3
    zed-editor
  ];
  # programs.kdeconnect.enable = true;
  programs = {
    # firefox.enable = true;
    mangohud.enable = true;
    uv.enable = true;
    mpv.enable = true;
  };
}
