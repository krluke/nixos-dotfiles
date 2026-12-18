{ pkgs, ... }:
let
  lidPowerSave = pkgs.writeShellScript "lid-power-save" ''
    set -u

    niri="${pkgs.niri}/bin/niri"
    ppd="${pkgs.power-profiles-daemon}/bin/powerprofilesctl"

    get_lid() {
      for f in /proc/acpi/button/lid/*/state; do
        if [ -r "$f" ]; then
          awk '{print $2}' "$f" 2>/dev/null || echo unknown
          return
        fi
      done
      echo unknown
    }

    get_ac() {
      for f in /sys/class/power_supply/AC*/online /sys/class/power_supply/ADP*/online; do
        if [ -r "$f" ]; then
          if [ "$(cat "$f" 2>/dev/null)" = "1" ]; then
            echo on
            return
          fi
        fi
      done
      echo off
    }

    get_internal_output() {
      "$niri" msg outputs 2>/dev/null | sed -n 's/^Output ".*" (\(eDP-[^)]*\)).*$/\1/p' | head -n1
    }

    apply_lid() {
      out="$(get_internal_output)"
      [ -n "$out" ] || return 0
      case "$1" in
        closed) "$niri" msg output "$out" off >/dev/null 2>&1 || true ;;
        open)   "$niri" msg output "$out" on  >/dev/null 2>&1 || true ;;
      esac
    }

    saved_profile=""

    apply_profile() {
      if [ "$1" = "closed" ] && [ "$2" = "off" ]; then
        if [ -z "$saved_profile" ]; then
          current="$("$ppd" get 2>/dev/null || true)"
          if [ -n "$current" ] && [ "$current" != "power-saver" ]; then
            saved_profile="$current"
            "$ppd" set power-saver >/dev/null 2>&1 || true
          fi
        fi
      elif [ -n "$saved_profile" ]; then
        "$ppd" set "$saved_profile" >/dev/null 2>&1 || true
        saved_profile=""
      fi
    }

    lid="$(get_lid)"
    ac="$(get_ac)"
    apply_lid "$lid"
    apply_profile "$lid" "$ac"

    while sleep 2; do
      new_lid="$(get_lid)"
      new_ac="$(get_ac)"
      if [ "$new_lid" = "$lid" ] && [ "$new_ac" = "$ac" ]; then
        continue
      fi
      old_lid="$lid"
      lid="$new_lid"
      ac="$new_ac"
      if [ "$lid" != "$old_lid" ]; then
        apply_lid "$lid"
      fi
      apply_profile "$lid" "$ac"
    done
  '';
in
{
  # Hold a logind "handle-lid-switch" block inhibitor for the whole session.
  # This takes effect immediately (no logind restart needed) and keeps Wi-Fi
  # and OpenCode sessions running while the laptop lid is closed.
  systemd.user.services.lid-inhibit = {
    Unit = {
      Description = "Ignore laptop lid close (keep Wi-Fi and OpenCode running)";
      After = [ "default.target" ];
    };

    Service = {
      ExecStart = "${pkgs.systemd}/bin/systemd-inhibit --what=handle-lid-switch --who=opencode-lid --why=\"Keep Wi-Fi and OpenCode running while lid is closed\" --mode=block ${pkgs.coreutils}/bin/sleep infinity";
      Restart = "always";
      RestartSec = 2;
    };

    Install.WantedBy = [ "default.target" ];
  };

  # Save battery while the lid is closed:
  # - turn only the internal eDP panel off (external monitors stay on)
  # - switch to power-saver only when on battery, restoring the previous
  #   profile when the lid opens or AC is connected again
  systemd.user.services.lid-power-save = {
    Unit = {
      Description = "Power off internal display on lid close and use power-saver on battery";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" "niri.service" ];
      ConditionEnvironment = "NIRI_SOCKET";
    };

    Service = {
      ExecStart = "${lidPowerSave}";
      Restart = "always";
      RestartSec = 2;
    };

    Install.WantedBy = [ "graphical-session.target" ];
  };
}
