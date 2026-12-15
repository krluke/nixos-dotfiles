{ config, pkgs, inputs, ... }:
{
  home.username = "krluke";
  home.homeDirectory = "/home/krluke";
  home.stateVersion = "26.05";
  imports = [
    ./programs/default.nix
  ];

  # Screenshots (niri screenshot-path and grim keybinds) are saved here.
  home.file."Pictures/Screenshots/.keep".text = "";
  home.packages = with pkgs; [
    tree
    gh
    nodejs
    nuclei
    inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.opencode
    proton-vpn
    proton-vpn-cli
    wireguard-tools
    clamav
  ];
}
