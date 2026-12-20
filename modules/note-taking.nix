{ config, lib, pkgs, ... }:

{
  imports = [
    ./unfree.nix
  ];

  environment.systemPackages = with pkgs; [
    obsidian
    typst
  ];

  unfreePkgs = [ "obsidian" ];
}
