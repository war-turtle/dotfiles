{ config, pkgs, ... }: 
{
  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };
  
  programs.dconf.profiles.user.databases = [
    {
      settings = {
        "org/gnome/shell/keybindings" = {
          switch-to-application-1 = [ "<Alt>1" ];
          switch-to-application-2 = [ "<Alt>2" ];
          switch-to-application-3 = [ "<Alt>3" ];
          switch-to-application-4 = [ "<Alt>4" ];
          switch-to-application-5 = [ "<Alt>5" ];
          switch-to-application-6 = [ "<Alt>6" ];
          switch-to-application-7 = [ "<Alt>7" ];
          switch-to-application-8 = [ "<Alt>8" ];
          switch-to-application-9 = [ "<Alt>9" ];
        };
      };
    }
  ];

}