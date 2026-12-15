# Not entirely fish config, but I mostly save the variable on shell config anyway
{ config, ... }:

# Bitwarden SSH socket, depend on wether bitwarden is from native package or with flatpak
let
  native = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
  flatpak = "${config.home.homeDirectory}/.var/app/com.bitwarden.desktop/data/.bitwarden-ssh-agent.sock";
in

{
  home.sessionVariables = {
    SSH_AUTH_SOCK = flatpak; # Or native
  };
}
