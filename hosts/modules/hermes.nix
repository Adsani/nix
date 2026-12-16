{ config, ... }:

{
  services.hermes-agent = {
    enable = true;
    environmentFiles = [ "/var/lib/hermes/env" ];
    addToSystemPackages = true;
  };
  services.ollama.enable = true;
  services.ollama.environmentVariables = {
    OLLAMA_CONTEXT_LENGTH = "65536";
  };
}
