# fish aliases
{ ... }:

{
  programs.fish.shellAliases = {
    ls = "eza --icons --group-directories-first -1";
    cat = "bat";
    lsblk = "lsblk -o NAME,SIZE,TYPE,FSTYPE,LABEL,UUID,MOUNTPOINTS";
  };
}
