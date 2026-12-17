{ config, pkgs, ... }:

let
  hdmi1 = pkgs.writeShellScriptBin "hdmi1" ''
    ${pkgs.ddcutil}/bin/ddcutil --mfg=GSM setvcp 0xf4 0x0090 --i2c-source-addr=0x50 --noverify
  '';
  hdmi2 = pkgs.writeShellScriptBin "hdmi2" ''
    ${pkgs.ddcutil}/bin/ddcutil --mfg=GSM setvcp 0xf4 0x0091 --i2c-source-addr=0x50 --noverify
  '';
in
{
    # Install firefox.
  programs.firefox.enable = true;
  programs.zsh.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
     vim
     wget
     mesa-demos
     efibootmgr
     vscode
     ddcutil # used to control the brightness of external monitor
     hdmi1
     hdmi2
     ghostty
     gnomeExtensions.clipboard-history
     gnomeExtensions.dash-to-dock
     gnomeExtensions.multi-monitor-bar
     gnomeExtensions.brightness-control-using-ddcutil
     gnome-extension-manager # Optional GUI for tweaking settings
     gnome-tweaks # Optional, useful for managing extensions via GUI
     chezmoi
     zellij
     git
     fzf
     zoxide
     proton-vpn
     starship
  ];

  # changes to control brightness of external monitor
  hardware.i2c.enable = true;

  services.udev.packages = with pkgs; [
    ddcutil
  ];
}