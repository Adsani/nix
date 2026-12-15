# It's not a desktop app
# But it's not a shell either
# Eh my config my rules. I classified TUI as Apps
{ createSymlink, ... }:

let
  dotsPath = "home-manager/modules/apps/superfile/config";
in
{
  programs = {
    superfile.enable = true;
    fish.functions.spf = ''
      set -l lastdir "$HOME/.local/state/superfile/lastdir"
      command superfile $argv
      if test -f "$lastdir"
        source "$lastdir"
        rm -f -- "$lastdir"
      end
    '';
  };
  xdg.configFile.superfile.source = createSymlink "${dotsPath}";
}
