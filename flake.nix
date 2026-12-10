{
  description = "Home Manager configuration of agent";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The QA module is still on the feat/qa-module branch (spabreaks/agent-sandbox#11).
    # Drop the ?ref once it is merged.
    agent-sandbox.url = "git+https://github.com/spabreaks/agent-sandbox?ref=feat/qa-module";
  };

  outputs =
    { nixpkgs, home-manager, agent-sandbox, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      homeConfigurations."agent" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        # Specify your home configuration modules here, for example,
        # the path to your home.nix.
        modules = [
          agent-sandbox.homeManagerModules.qa
          ./home.nix
        ];

        # Optionally use extraSpecialArgs
        # to pass through arguments to home.nix
      };
    };
}
