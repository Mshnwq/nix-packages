# All packages of the flake. A new one also goes in the matrix of
# .github/workflows/packages.yml, or it is never pushed to the cache.
{ pkgs }:
let
  inherit (pkgs) callPackage;
  glim-unwrapped = callPackage ./glim-unwrapped { };
in
{
  default = callPackage ./scripts { };
  glim = callPackage ./glim { inherit glim-unwrapped; };
  fmtron = callPackage ./fmtron { };
  mermaid-ascii = callPackage ./mermaid-ascii { };
  merman = callPackage ./merman { };
  mercat = callPackage ./mercat { };
  sparta = callPackage ./sparta { };
  scout = callPackage ./scout { };
  dclint = callPackage ./dclint { };
  kcaster = callPackage ./kcaster { };
}
