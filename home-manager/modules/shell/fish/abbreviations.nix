{ settings, ... }:

{
  programs.fish.shellAbbrs = {
    neofetch = "fastfetch -c neofetch.jsonc";
    ff = "fastfetch";
    lg = "lazygit";
    ll = "ls -l";
    la = "ls -a";
    lsa = "ls -a";
    lla = "ls -la";
    hms = "home-manager switch -b backup --flake ~/${settings.configPath}#${settings.username}@${settings.hostname}";
    nrs = "sudo nixos-rebuild switch --flake ~/${settings.configPath}#${settings.hostname}";
    nixdate = "nix flake update --flake ~/${settings.configPath} && sudo nixos-rebuild switch --flake ~/${settings.configPath}#${settings.hostname}";
  };
}
