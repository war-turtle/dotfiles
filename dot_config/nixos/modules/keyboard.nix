{ config, pkgs, ...}: 
{
  # Optional, but makes sure that when you type the make palm rejection work with keyd
  # https://github.com/rvaiya/keyd/issues/723
  environment.etc."libinput/local-overrides.quirks".text = ''
    [Serial Keyboards]
    MatchUdevType=keyboard
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';

  services.keyd = {
    enable = true;
    keyboards = {
      # The name is just the name of the configuration file, it does not really matter
      default = {
        ids = [ "0001:0001:093d12dc" ]; # config for laptop's keyboard
        extraConfig = ''
          # put here the config file without the ids part
          [main]
          capslock = layer(control_layer)
          leftalt = overload(alt_layer, leftmeta)
          leftmeta = layer(meta_layer)

          [control_layer:C]
          j = down
          k = up
          h = left
          l = right
          [ = esc

          [alt_layer:C]
          tab = swapm(alt_meta_layer, tab)
          ` = swapm(alt_meta_layer, `)

          [alt_meta_layer:M]

          [meta_layer:A]
        '';
      };

      keychron = {
        ids = [ "3434:0a20:82e5a60e" ]; # config for keychron's keyboard
        extraConfig = ''
          # put here the config file without the ids part
          [main]
          capslock = layer(control_layer)
          leftmeta = overload(meta_layer, leftmeta)

          [control_layer:C]
          j = down
          k = up
          h = left
          l = right
          [ = esc

          [meta_layer:C]
          tab = swapm(alt_meta_layer, tab)
          ` = swapm(alt_meta_layer, `)

          [alt_meta_layer:M]
        '';
      };
    };
  };

}