{ settings, ... }:

{
  imports = [
    ./alias.nix
    ./abbreviations.nix
    ./variables.nix
  ];
  programs.fish = {
    enable = true;
    functions.fish_greeting = ""; # Remove the "welcome to fish" yada yada
    interactiveShellInit = ''
      # Edit this at your nix config/home-manager/modules/shell/fish/default.nix using nix syntax
      # Greeting only in a real terminal, and not inside Zed
      # fastfetch using raw format to show gif will make Zed crash
      if isatty stdin; and isatty stdout; and not set -q ZED_ENVIRONMENT; and test "$TERM_PROGRAM" != zed
          figlet -f slant ${settings.username} # Your terminal greetings.
          fastfetch
      end
    '';
    shellInit = ''
      fish_add_path ~/.nix-profile/bin ~/.local/bin
    '';
  };
}
