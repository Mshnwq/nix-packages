{
  description = "Helper scripts and extra packages for devenv shells";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = import ./pkgs { inherit pkgs; };

      apps.${system}.scout = {
        type = "app";
        program = pkgs.lib.getExe self.packages.${system}.scout;
      };
    };
}
