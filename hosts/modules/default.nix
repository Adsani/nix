{ settings, ... }:

{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./fonts.nix
    ./gaming.nix
    ./graphics-intel.nix
    ./networking.nix
    ./nix.nix
    ./programs.nix
    ./desktop
    ./security.nix
    ./virtualisation.nix
    ./users.nix
  ];

  time.timeZone = settings.timeZone;
  i18n.defaultLocale = settings.locale;

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 100;
  };

  services.openssh.enable = true;
  services.flatpak.enable = true;

  # Do not change after install.
  system.stateVersion = "26.05";
}
