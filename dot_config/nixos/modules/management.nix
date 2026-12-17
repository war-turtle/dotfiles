{ config, pkgs, ... }:
{
  # hard link duplicate files in /nix/store
  nix.optimise.automatic = true;
  # to optimise storage on every build
  nix.settings.auto-optimise-store = true;

  # to automatically garbage collect every week
  nix.gc = {
    automatic = true;
    dates = "weekly";
    persistent = true; # Runs on next boot if computer is off during the schedule
    options = "--delete-older-than 15d";
  };

  # stop writing file read timestamps to save ssd writes
  fileSystems."/".options = [ "noatime" ];

  # keep journalctl logs in ram to save ssd writes
  services.journald.settings.Journal = {
    Storage = "volatile";
    RuntimeMaxUse = "64M";
  };

  # Ensure periodic SSD TRIM is active (enabled by default, good to be explicit)
  services.fstrim.enable = true;
}