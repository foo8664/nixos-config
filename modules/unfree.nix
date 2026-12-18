{ config, lib, ... }:

{
  # Other modules should import unfree.nix and define their own options.unfreePkgs
  # list, these will later be merged into a single list, that's passed to allowUnfreePredicate.
  #
  # This is needed because allowUnfreePredicate is a function, and therefore cannot
  # be defined multiple times (and obviously, can't be merged)
  options.unfreePkgs = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
  };

  # This is fine bc of lazy evaluation
  config.nixpkgs.config.allowUnfreePredicate =
    pkg: builtins.elem (lib.getName pkg) config.unfreePkgs;
}
