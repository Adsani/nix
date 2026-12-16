{ settings, pkgs, ... }:

{
  users.users.${settings.username} = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "libvirtd"
      "vboxusers"
    ];
  };
}
