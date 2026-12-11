{
  description = "My first NixOS cfg with Flakes";

  inputs = {
    # Main repo (unstable version)
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # Millennium for Steam
    millennium.url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";

    # Honkers Railway Launcher (HoYoverse games)
    aagl = {
      url = "github:ezKEa/aagl-gtk-on-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, millennium, aagl, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      
      # Pass the input data to all .nix files
      specialArgs = { inherit inputs; };

      modules = [
        ./hardware-configuration.nix
        ./configuration.nix

        aagl.nixosModules.default
        {
          nix.settings = aagl.nixConfig;
          programs.honkers-railway-launcher.enable = true;
        }
      ];
    };
  };
}
