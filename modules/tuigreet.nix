{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    tuigreet
  ];

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        # I'd like to have a variable set by modules/niri.nix and others that
        # allows for other files to know which WM is in use, but for now, that's
        # not particularly important.
        #
        # In the future, I should probably implement this via specialArgs
        command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd niri";
        user = "diego";
      };
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";

    # These are default (are they ?), but better safe than sorry.
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
}
