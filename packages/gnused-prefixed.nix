{ pkgs }:
pkgs.runCommand "gnused-prefixed" {} ''
  mkdir -p $out/bin
  ln -s ${pkgs.gnused}/bin/sed $out/bin/gsed
''
