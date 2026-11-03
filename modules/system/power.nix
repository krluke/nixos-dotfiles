{ pkgs, ... }:
{
  # --- Power / battery ---
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  powerManagement.enable = true;
  powerManagement.powertop.enable = true;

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
