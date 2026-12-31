{
  description = "NixOS multi-host configurations for nixos-alons and nixos-desktop";

  inputs = {
    nixpkgs-laptop.url = "github:NixOS/nixpkgs/a70507a5bf7d2cf17e49402ec3da4471a4d2867d";
    home-manager-laptop = {
      url = "github:nix-community/home-manager/9119e111003c5f7bacaf5c51e554f93d8c32f1f1";
      inputs.nixpkgs.follows = "nixpkgs-laptop";
    };

    nixpkgs-desktop.url = "github:NixOS/nixpkgs/a70507a5bf7d2cf17e49402ec3da4471a4d2867d";
    home-manager-desktop = {
      url = "github:nix-community/home-manager/9119e111003c5f7bacaf5c51e554f93d8c32f1f1";
      inputs.nixpkgs.follows = "nixpkgs-desktop";
    };

    alkshell = {
      url = "github:Angel-Alonso-DS/Alkshell/f5f3252f94963310c757c3e774e863f3dfe820db";
      inputs.nixpkgs.follows = "nixpkgs-laptop";
      inputs.home-manager.follows = "home-manager-laptop";
    };

    nix-snapd = {
      url = "github:nix-community/nix-snapd/f7694a0e26d890e285137e1b726b1b44038805c4";
      inputs.nixpkgs.follows = "nixpkgs-desktop";
    };

    bedrock-on-linux.url = "github:Wyze3306/BedrockOnLinux/276ae7bd6172c588b7311cb70faf3145a0af3fd2";

    split-monitor-workspaces.url = "github:zjeffer/split-monitor-workspaces/dd46f248e37ccd8d1e39312c45db5a4967b32ce3";
  };

  outputs = { self, nixpkgs-laptop, home-manager-laptop, nixpkgs-desktop
    , home-manager-desktop, nix-snapd, bedrock-on-linux
    , split-monitor-workspaces, ... }@inputs: {
      nixosConfigurations."nixos-alons" = nixpkgs-laptop.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./laptop/configuration.nix

          home-manager-laptop.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "backup";

            home-manager.users."alonso" = import ./laptop/home.nix;
          }
        ];
      };

      nixosConfigurations."nixos-desktop" = nixpkgs-desktop.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };

        modules = [
          ./desktop/configuration.nix

          {
            environment.systemPackages = [
              bedrock-on-linux.packages.x86_64-linux.default
            ];
          }

          home-manager-desktop.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "backup";

            home-manager.users."alonso" = import ./desktop/home.nix;
          }

          nix-snapd.nixosModules.default
          {
            services.snap.enable = false;
          }
        ];
      };
    };
}
