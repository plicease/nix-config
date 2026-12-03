{
  description = "Shared ARM64 macOS tools";

  inputs.nixpkgs.url =
    "github:NixOS/nixpkgs/ca1659429c95";

  outputs = { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};

      custom = name:
        import ./packages/${name}.nix { inherit pkgs; };

    in {
      packages.${system}.default = pkgs.buildEnv {
        name = "mac-tools";

        paths = with pkgs; [
          coreutils-prefixed
          curl
          dosfstools
          gh
          git
          gnumake
          golangci-lint
          htop
          just
          mtools
          ncdu
          ncftp
          pwgen
          qemu
          ripgrep
          unzip
          xz
          mariadb.client

          (custom "findutils-prefixed")
          (custom "grep-prefixed")
          (custom "gnused-prefixed")
          (custom "inetutils-minimal")
        ];
      };
    };
}
