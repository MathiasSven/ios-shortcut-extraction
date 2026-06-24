{
  description = "Testing Packwiz Installer";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    jail-nix.url = "sourcehut:~alexdavid/jail.nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      jail-nix,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      jail = jail-nix.lib.init pkgs;

      inherit (pkgs)
        lib
        callPackage
        mkShell
        ;

      shortcut-sign = callPackage ./nix/shortcut-sign { };

      inherit (jail.combinators)
        mount-cwd
        ;

    in
    {
      packages.${system} = {
        jailed-shortcut-sign = jail "shortcut-sign" shortcut-sign [
          mount-cwd
        ];
        default = self.packages.${system}.jailed-shortcut-sign;
      };

      devShells.${system}.default = mkShell {
        packages = with pkgs; [
          jq
          gnustep-base  # plutil

          self.packages.${system}.jailed-shortcut-sign
        ];
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
