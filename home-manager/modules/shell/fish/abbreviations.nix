{ ... }:

{
  programs.fish.shellAbbrs = {
    neofetch = "fastfetch -c neofetch.jsonc";
    ff = "fastfetch";
    lg = "lazygit";
    ll = "ls -l";
    la = "ls -a";
    lsa = "ls -a";
    lla = "ls -la";
    hms = "home-manager switch -b backup --flake ~/nix#adsani@Adsani-Fedora";
    nrs = "sudo nixos-rebuild switch --flake ~/nix#Adsani-NixOS";
    nixdate = "nix flake update --flake ~/nix && sudo nixos-rebuild switch --flake ~/nix#Adsani-NixOS";
  };
}
