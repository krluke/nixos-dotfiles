{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware.nix
    ./boot.nix
    ../../modules/system
    ../../modules/desktop
  ];
  services.clamav = {
    daemon.enable = true;    # clamd デーモン
    updater.enable = true;   # freshclam 自動更新
  };
  system.stateVersion = "26.05";
}
