{ config, lib, pkgs, ... }:

{
  # Packages needed for niri
  # The config might also require some extra stuff (e.g. pipewire for wpctl)
  # but these are added separetly
  environment.systemPackages = with pkgs; [
    swaybg
    swaylock
    fuzzel
    waybar
    xwayland-satellite
    wl-clipboard
  ];

  programs.niri.enable = true;
}
