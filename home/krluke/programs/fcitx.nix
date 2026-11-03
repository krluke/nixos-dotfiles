{ ... }:
{
  # Fcitx5 as a systemd user service instead of niri spawn-at-startup.
  # Background: launching fcitx5 from niri's spawn-at-startup (same second as
  # the compositor) repeatedly left it wedged in state 0 ("closed"), ignoring
  # both hotkeys and `fcitx5-remote` switches until manually restarted.
  # Ordered after niri.service + graphical-session.target, it starts once the
  # session (Wayland socket, bus, WAYLAND_DISPLAY in the user manager env) is
  # fully up. Restart=always so the daemon always comes back: fcitx5's own
  # tray-menu "Restart" exits 0 (clean), which with on-failure left the
  # service dead and the tray icon gone until manually started. To stop it
  # deliberately, use `systemctl --user stop fcitx5` (not fcitx5-remote -e).
  systemd.user.services.fcitx5 = {
    Unit = {
      Description = "Fcitx5 input method framework";
      After = [ "graphical-session.target" "niri.service" ];
      BindsTo = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Install.WantedBy = [ "graphical-session.target" ];
    Service = {
      # /run/current-system/sw/bin/fcitx5 is the fcitx5-with-addons wrapper
      # (with mozc) installed by i18n.inputMethod. Foreground mode (-D is the
      # default): systemd supervises the process, so no -d/daemonize.
      ExecStart = "/run/current-system/sw/bin/fcitx5 --replace";
      Restart = "always";
      RestartSec = 2;
    };
  };
}
