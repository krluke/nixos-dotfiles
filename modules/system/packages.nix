{ pkgs, ... }:
{
  nixpkgs.config.allowUnfreePackages = [ "cloudflare-warp" ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    fuzzel
    fastfetch
    grim          # screenshot tool (Wayland)
    slurp         # region selector for screenshots
    wl-clipboard  # wl-copy / wl-paste for clipboard integration
    btop
    brightnessctl # screen brightness (XF86 keys already bound in niri-config.kdl)
    iw            # `iw dev wlp194s0 link` — check real WiFi link speed
    wavemon       # live WiFi signal monitor
    mtr           # traceroute + loss check to college gateway
    speedtest-cli # throughput tests
    powertop      # `sudo powertop` — find battery hogs
    cloudflare-warp # `warp-cli` + `warp-svc` daemon (Cloudflare WARP/Zero Trust)
    xwayland-satellite # XWayland for niri (needed for Steam and other X11 apps)
  ];

  # Cloudflare WARP: no NixOS module in nixpkgs, so wire up the daemon manually.
  # systemd.services.* is merged into the package unit as a drop-in, keeping ExecStart.
  systemd.packages = [ pkgs.cloudflare-warp ];
  systemd.services.warp-svc.wantedBy = [ "multi-user.target" ];

  programs.firefox.enable = true;
  programs.zsh.enable = true;
}
