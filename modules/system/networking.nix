{ pkgs, ... }:
{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.macAddress = "preserve";
  networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];
  networking.firewall.checkReversePath = false;

  # --- College 802.1X speed fixes (MT7925 + roaming APs) ---
  # Disable WiFi powersave: MediaTek cards stall on 802.1X with powersave on.
  # Costs a little battery, but fixes latency/throughput drops.
  networking.networkmanager.wifi.powersave = false;
  # Don't randomize MAC while scanning: your journal shows a new local MAC on
  # every roam, forcing full 802.1X re-auth (and auth timeouts) each hop.
  networking.networkmanager.wifi.scanRandMacAddress = false;

  # Local DNS cache: faster lookups, still uses college DNS upstream.
  services.resolved.enable = true;

  # TCP BBR: better throughput on congested/lossy college WiFi.
  boot.kernel.sysctl = {
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "fq";
  };
}
