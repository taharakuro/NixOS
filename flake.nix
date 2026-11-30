{
  description = "NixOS configuration with Niri and Noctalia";

  inputs = {
    # Стабильная ветка 26.11. Home Manager обязан быть на той же релизной ветке.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hytale-launcher = {
      url = "github:JPyke3/hytale-launcher-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bedrock-on-linux = {
      url = "github:Wyze3306/BedrockOnLinux";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      disko,
      ...
    }@inputs:
    let
      # имя пользователя задаётся один раз и доступно всем модулям как аргумент `username`
      username = "tahara";
    in
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        # system не нужен: платформу задаёт nixpkgs.hostPlatform в hardware-configuration.nix
        specialArgs = { inherit inputs username; };

        modules = [
          disko.nixosModules.disko
          home-manager.nixosModules.home-manager
          ./hosts/nixos
          ./modules/nixos
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "hm-backup";
              extraSpecialArgs = { inherit inputs; };
              users.${username} = import ./home;
            };
          }
        ];
      };
    };
}
