{ ... }:
{
  security = {
    sudo.enable = false;
    sudo-rs.enable = true;
    pam.services = {
      login.fprintAuth = true;
      sudo.fprintAuth = true;
      greetd.fprintAuth = true;
    };
  };
  services.fprintd.enable = true;
}
