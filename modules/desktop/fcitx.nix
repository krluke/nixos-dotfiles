{ pkgs, ... }:
{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
        kdePackages.fcitx5-configtool
      ];
      # System-wide default hotkeys (written to /etc/xdg/fcitx5/config).
      # Note: an existing ~/.config/fcitx5/config takes precedence, so if
      # you change triggers in fcitx5-configtool GUI, update that file too.
      settings.globalOptions."Hotkey/TriggerKeys" = {
        "0" = "Control+space";
        "1" = "Zenkaku_Hankaku";
        "2" = "Hangul";
      };
    };
  };
}
