{ pkgs, lib, ... }:

{
  networking.networkmanager.logLevel = "DEBUG";

  systemd.services.wpa_supplicant.script = lib.mkForce ''
    exec ${pkgs.wpa_supplicant}/sbin/wpa_supplicant -d -s -u -Dnl80211,wext -i wlp194s0 -c /etc/wpa_supplicant/imperative.conf
  '';
}
