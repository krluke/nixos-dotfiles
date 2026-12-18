{ pkgs, ... }:
{
  # --- Power / battery ---
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  powerManagement.enable = true;
  powerManagement.powertop.enable = true;

  # Keep Wi-Fi and long-running work (e.g. OpenCode) alive when the lid closes.
  # Ignore the lid switch on battery, AC power, and when docked instead of
  # suspending. The display still turns off, but the system stays awake.
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  # --- Battery lifespan ---
  # Keep the ThinkPad battery between 75% and 80% when plugged in instead of
  # sitting at 100%. This significantly reduces calendar aging/swelling and
  # matches the charge thresholds recommended by UPower's hardware database.
  systemd.services.thinkpad-battery-charge-limit = {
    description = "Limit ThinkPad battery charge to 80% (resume at 75%)";
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-udevd.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      for bat in /sys/class/power_supply/BAT*; do
        [ -e "$bat/charge_control_end_threshold" ] || continue
        echo 75 > "$bat/charge_control_start_threshold" 2>/dev/null || true
        echo 80 > "$bat/charge_control_end_threshold" 2>/dev/null || true
      done
    '';
  };

  # Don't power on Bluetooth at boot (saves ~0.5-1W if you don't use it).
  # Flip to true if you use BT mouse/headphones daily.
  hardware.bluetooth.powerOnBoot = false;

  # --- Screen brightness permissions ---
  # brightnessctl talks to /sys/class/backlight/amdgpu_bl1, which is
  # root-owned by default. This udev rule hands group-write to `video`
  # so your user (in video group, see users.nix) can change brightness
  # without sudo. Niri already binds XF86MonBrightnessUp/Down to
  # brightnessctl in niri-config.kdl.
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="backlight", RUN+="${pkgs.coreutils}/bin/chgrp video $sys$devpath/brightness", RUN+="${pkgs.coreutils}/bin/chmod g+w $sys$devpath/brightness"
  '';
}
