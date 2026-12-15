# Userwide Bitwarden Desktop
{ pkgs, config, ... }:

let
  SSH = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
in
{
  home = {
    packages = with pkgs; [ bitwarden-desktop ];
    # For SSH Authentication
    sessionVariables.SSH_AUTH_SOCK = "${SSH}";
  };
}
