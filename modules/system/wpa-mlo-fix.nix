{ pkgs, ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      wpa_supplicant = prev.wpa_supplicant.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ./wpa-mlo-fix.patch ];
      });
    })
  ];
}
