{ pkgs, ... }:

{
  programs.mpv = {
    enable = true;
    scripts = with pkgs.mpvScripts; [
      material-osc
      thumbfast
    ];
    extraInput = ''
      # I got so many accident pushing both of these keys
      esc ignore
      q ignore

      # In the other hands, use this
      Ctrl+q quit
      Alt+q quit
      ENTER cycle fullscreen

      # Volume stuff
      UP add volume 2
      DOWN add volume -2
      Ctrl+UP add volume 10
      Ctrl+DOWN add volume -10

      # Playback stuff
      Ctrl+RIGHT seek 60
      Ctrl+LEFT seek -60
    '';
  };
}
