{ pkgs, ... }:

{
  programs = {
    fish.enable = true; # must be system-level so it lands in /etc/shells
    # needed for LazyVim/Mason binaries
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc
        glibc
      ];
    };
    captive-browser = {
      enable = true;
      interface = "wlp9s0"; # Change your own based on the output of `ip a` command
    };
    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        #ytm-rs required this to launch the appimage
        extraPkgs = pkgs: with pkgs; [
          stdenv.cc.cc.lib
          webkitgtk_4_1
          gtk3
          cairo
          gdk-pixbuf
          libsoup_3
          glib-networking
          openssl
          alsa-lib
          dbus
          libayatana-appindicator
        ];
      };
    };
    nano.enable = false; # I use neovim BTW
  };
  # For app such as steam
  nixpkgs.config.allowUnfree = true;
  services.flatpak.enable = true;

  # Minimal system set; everything else lives in home.nix
  environment.systemPackages = with pkgs; [
    git
    neovim
    wget
    unzip
    nixd
  ];
}
