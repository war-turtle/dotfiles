{
  description = "My NixOS Configuration";

  inputs = {
    # Point to your desired Nixpkgs branch (e.g., nixos-25.05 or nixos-unstable)
    # this will go to github and fetch flake.nix file from <org>/<repo>/<branch> root 
    # and it will use the outputs from that flake file
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Add Home Manager matching your NixOS release
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: 
  let
    username = "kartik";
  in
  {
    # Replace 'nixos' below with your actual hostname (check networking.hostName)
    # to track configuration file for multiple systems using this flake.nix file, just create multiple nixosConfigurations.<hostname> keys
    # nixpkgs.lib.nixosSystem function calls every module with specialArgs passed to them when you run `nixos-rebuild switch --flake <path>#hostname`
    # so every modules is just a function nixosSystem also make sure to replace things like pkgs with nixpkgs from your input
    # configuration.nix passsed in the module is also a function which takes input
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      
      # Makes 'inputs' and 'self' available inside configuration.nix if you ever want them
      specialArgs = { 
        inherit inputs self username;
      };
      
      # Loads your existing configuration.nix untouched!
      modules = [
        ./configuration.nix
        ./modules/keyboard.nix
        ./modules/packages.nix
        ./modules/nvidia.nix
        ./modules/desktop.nix
        ./modules/management.nix

        # Import the Home Manager NixOS module
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.kartik = ./home.nix;
          
          # Optional: Pass inputs/specialArgs to home.nix as well
          home-manager.extraSpecialArgs = { inherit inputs username; };
        }
      ];
    };
  };
}