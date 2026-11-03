{ pkgs, ... }:
{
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
  ];
  programs.firefox.enable = true;
  programs.zsh.enable = true;
}
