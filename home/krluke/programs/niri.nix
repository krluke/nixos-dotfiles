{ ... }:
{
  # Install split niri configs to ~/.config/niri/ (live-reloaded by niri).
  # Main config (niri-config.kdl) includes these files at the end so they
  # override defaults (last definition wins for binds).
  xdg.configFile."niri/layout.kdl".source = ../niri-layout.kdl;
  xdg.configFile."niri/window-rules.kdl".source = ../niri-window-rules.kdl;
  xdg.configFile."niri/keybinds.kdl".source = ../niri-keybinds.kdl;
  xdg.configFile."niri/animations.kdl".source = ../niri-animations.kdl;
  xdg.configFile."niri/autostart.kdl".source = ../niri-autostart.kdl;

  # Main niri config. Based on default config with two fixes:
  # - spawn-at-startup "waybar" removed (waybar is started by systemd service,
  #   spawning it here too creates a duplicate bar).
  # - prefer-no-csd enabled (required for alacritty transparency to render).
  xdg.configFile."niri/config.kdl".source = ../niri-config.kdl;
}
