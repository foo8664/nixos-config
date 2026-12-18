# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [
      # Include files
      ./modules/users.nix
      ./modules/sec/block_ca.nix
      ./hosts/laptop-L14/keymap.nix
      ./hosts/laptop-L14/battery.nix
      ./hosts/laptop-L14/keymap.nix
      ./hosts/laptop-L14/hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    # Rice/WM stuff
    alacritty
    swaybg
    swaylock
    fuzzel
    waybar
    xwayland-satellite
    orchis-theme

    # Docs and what not
    man-pages
    man-pages-posix

    vimgolf

    # Dev stuff
    vim
    neovim
    tree-sitter
    tmux
    git
    gnupg
    pinentry-curses
    gcc
    binutils
    gnumake
    autoconf
    valgrind
    gdb
    rustc
    rustfmt
    rust-analyzer
    cargo
    python3

    pwntools
    radare2
    ghidra
    ltrace
    dnsmasq
    qemu

    # Normal stuff I use
    fastfetch
    silver-searcher
    indent
    curl
    bat
    bc
    zip
    unzip
    file
    sioyek
    firefox
    signal-desktop
    keepassxc
    syncthing
    asciinema
    libreoffice-qt
    libqalculate
    bluez
    wl-clipboard
    acpi
    lm_sensors
    brightnessctl
    xdg-user-dirs
    proton-vpn
    geogebra6
    typst
    marktext

    jdk
  ];

  programs.gamemode.enable = true;

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-original"
    "steam-unwrapped"
    "steam-run"
    "geogebra"
  ];

  programs.niri.enable = true;
  programs.steam.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Mostly for SKlauncher, should probably move to another file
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

  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-curses;
    enableSSHSupport = true;
  };

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.flatpak.enable = true;

  time.timeZone = "Brazil/East";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;

  documentation = {
    doc.enable = true;
    dev.enable = true;
    man.enable = true;
    enable = true;
  };

  # DO NOT CHANGE!! NEVER!!
  system.stateVersion = "25.11";
}
