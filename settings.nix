# Your personal config
{
  username = "yourusername";
  hostname = "yourhostname";
  system = "x86_64-linux";
  gitName = "yourgitname";
  gitEmail = "yourgit@email.com";

  locale = "en_US.UTF-8";
  keyboardLayout = "us";
  timeZone = "Asia/Jakarta";

  # I added this for those who store the config difference than mine
  # This will be used across all the config in this repo relative to user home directory `~`
  # For examples:
  # ~/nix (default)
  # ~/config/nix
  # ~/dotfiles
  # etc.
  #
  # With this, any config that depend on the config path will correct regardless where the config file is
  # Including rebuilding, and updating (nixdate)
  # NOTE: Won't work in /etc
  configPath = "nix"; # Path of this repo relative to your home directory
}
