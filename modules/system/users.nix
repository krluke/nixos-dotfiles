{ pkgs, ... }:
{
  users.users.krluke = {
    isNormalUser = true;
    description = "krluke";
    extraGroups = [ "networkmanager" "wheel" "video" ];
    shell = pkgs.zsh;
  };
}
