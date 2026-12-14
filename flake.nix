{
  description = "Home Assistant custom component: bunq";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.bunq
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          bunq = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          bunq = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.bunq;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
