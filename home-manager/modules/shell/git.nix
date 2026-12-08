{ settings, pkgs, ... }:

{
  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = settings.gitName;
          email = settings.gitEmail;
        };
        init.defaultBranch = "main";
      };
    };
    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };
  };
  home.packages = with pkgs; [ lazygit ];
}
