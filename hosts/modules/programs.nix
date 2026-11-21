{ pkgs, ... }:

{
  programs = {
    fish.enable = true; # must be system-level so it lands in /etc/shells
    steam.enable = true;
    steam.protontricks.enable = true;

    gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };
    gamescope.enable = true;
    # needed for LazyVim/Mason binaries
    nix-ld = {
      enable = true;
      libraries = with pkgs; [ stdenv.cc.cc glibc ];
    };
    captive-browser = {
      enable = true;
      interface = "wlp9s0";
    };
    appimage = {
      enable = true;
      binfmt = true;
    };
  };
  nixpkgs.config.allowUnfree = true;

  # Minimal system set; everything else lives in home.nix
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    unzip
    nixd
  ];
}
