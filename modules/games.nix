{ config, lib, pkgs, ... }:

{
  imports = [
    ./unfree.nix
  ];

  environment.systemPackages = with pkgs; [
    tailscale
    jdk
  ];

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      fuse3
      fuse2
      fuse
      nspr
      nss
      atk
      cups
      dbus
      cairo
      gtk3
      pango
      glib
      alsa-lib
      libGL
      libX11
      libXext
      libXcursor
      libXrandr
      libxrender
      libXxf86vm
      libxcomposite
      libxdamage
      libXext
      libXfixes
      libXrandr
      libXi
      libgbm
      expat
      libxcb
      libxkbcommon
      udev
      freetype
  ];

  unfreePkgs = [
    "steam"
    "steam-run"
    "steam-original"
    "steam-unwrapped"
  ];

  programs.steam.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.gamemode.enable = true;
}
