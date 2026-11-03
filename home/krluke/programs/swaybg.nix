{ pkgs, ... }:
{
  home.packages = [ pkgs.swaybg ];

  home.file.".wallpapers/hokusai_wallpaper.jpg".source = ../../../assets/hokusai_wallpaper.jpg;

  systemd.user.services.swaybg = {
    Unit = {
      Description = "Wallpaper daemon (swaybg)";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };

    Service = {
      ExecStart = "${pkgs.swaybg}/bin/swaybg -i %h/.wallpapers/hokusai_wallpaper.jpg -m fill";
      Restart = "on-failure";
      RestartSec = 3;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
