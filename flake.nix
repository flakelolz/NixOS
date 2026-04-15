{
  description = "Multi-host NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      settings = {
        # User configuration
        username = "flakelolz";
        editor = "neovim";
        browser = "zen";
        terminal = "kitty";
        terminalFileManager = "yazi";

        # System configuration
        locale = "en_US.UTF-8"; # CHOOSE YOUR LOCALE
        timezone = "America/Santo_Domingo"; # CHOOSE YOUR TIMEZONE
        kbdLayout = "us, us"; # CHOOSE YOUR KEYBOARD LAYOUT
        kbdVariant = ",intl"; # CHOOSE YOUR KEYBOARD VARIANT (Can leave empty)
        consoleKeymap = "us"; # CHOOSE YOUR CONSOLE KEYMAP (Affects the tty?)
      };
    in
    {
      templates = import ./dev-shells;

      nixosConfigurations = {
        desktop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          specialArgs = {
            inherit inputs;
          }
          // settings;

          modules = [
            ./hosts/desktop/configuration.nix
            inputs.home-manager.nixosModules.default
          ];
        };
      };
    };
}
