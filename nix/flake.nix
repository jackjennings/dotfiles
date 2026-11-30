{
  description = "Darwin system packages, replacing the Homebrew formula list";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, nix-darwin }:
    let
      system = "aarch64-darwin";
      overlays = [ (import ./overlay.nix) ];

      # acli is an Atlassian-signed binary with no source and no redistribution
      # grant. Allowed by name rather than flipping allowUnfree globally.
      config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [ "acli" ];

      pkgs = import nixpkgs { inherit system overlays config; };
    in
    {
      darwinConfigurations."Jacks-MacBook-Pro" = nix-darwin.lib.darwinSystem {
        inherit system;
        modules = [
          { nixpkgs = { inherit overlays config; }; }
          ./modules/system.nix
          ./modules/packages.nix
        ];
      };

      # Exposed so each hand-written derivation can be built and run on its own
      # (`nix build .#pup`) without activating a system generation.
      packages.${system} = {
        inherit (pkgs)
          acli
          agent-browser
          hell
          invoice
          pi-coding-agent
          pup
          z
          ;
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.nixpkgs-fmt pkgs.nix-prefetch-git ];
      };
    };
}
