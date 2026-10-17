{
  description = "my personal config files";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    omp.url = "github:can1357/oh-my-pi";
  };
  outputs =
    inputs@{ nixpkgs, home-manager, ... }:
    let
      mkHome =
        host: home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
          modules = [ ./home ];
          extraSpecialArgs = { inherit host inputs; };
        };
    in
    {
      homeConfigurations."vijeth@eccentricity" = mkHome "eccentricity";
      homeConfigurations."vijeth@perspicacity" = mkHome "perspicacity";

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;
    };

}