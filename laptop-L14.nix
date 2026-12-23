# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports = [
    # Include files
    ./modules/unfree.nix
    ./modules/users.nix
    ./modules/games.nix
    ./modules/niri.nix
    ./modules/dev.nix
    ./modules/tuigreet.nix
    ./modules/note-taking.nix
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

  networking.hostName = "laptop-L14";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;

  environment.systemPackages = with pkgs; [
    acpi
    bluez
    brightnessctl
    curl
    fastfetch
    file
    firefox
    geogebra6
    keepassxc
    killall
    libreoffice-qt
    lm_sensors
    proton-vpn
    signal-desktop
    sioyek
    syncthing
    tree
    unzip
    wl-clipboard
    xdg-user-dirs
    zip
  ];

  unfreePkgs = [
    "geogebra"
  ];

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  time.timeZone = "Brazil/East";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;

  # DO NOT CHANGE!! NEVER!!
  system.stateVersion = "25.11";
}
