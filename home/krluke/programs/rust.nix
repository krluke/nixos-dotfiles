{ pkgs, ... }:
{
  home.packages = with pkgs; [
    rustc
    cargo
    rustlings
    rust-analyzer
  ];
}
