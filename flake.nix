{
  description = "my personal config files";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    omp.url = "github:can1357/oh-my-pi";
  };
  outputs =
    inputs@{ nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";
      user = "vijeth";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      mkHome =
        { host, hasSecrets }:
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [ ./home ];
          extraSpecialArgs = {
            inherit inputs user host hasSecrets;
            dotfilesDir = "/home/${user}/dotfiles";
          };
        };
    in
    {
      homeConfigurations = {
        eccentricity = mkHome { host = "eccentricity"; hasSecrets = false; };
        perspicacity = mkHome { host = "perspicacity"; hasSecrets = true; };
        formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;
      };
    };
}