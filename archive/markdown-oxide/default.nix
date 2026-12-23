# Archived 2026-12-23: not in the flake or CI. The hashes were never verified by a
# full build. To restore, move back to pkgs/ and list it in pkgs/default.nix and
# the matrix of .github/workflows/packages.yml.
{ rustPlatform, fetchFromGitHub }:
rustPlatform.buildRustPackage {
  pname = "markdown-oxide";
  version = "git-46ec5ca";
  src = fetchFromGitHub {
    owner = "Feel-ix-343";
    repo = "markdown-oxide";
    rev = "46ec5ca0cfdfc98c4e67395afa120cf6eb39743b";
    hash = "sha256-+IQmBxS+Roxt2cqypf51loNvvs4rMizXKVMr+o08rck=";
  };
  cargoHash = "sha256-Ts+nuQkeZYvp1p8A0mv9SC83Ft/MjQQZG9eOlBFCkIg=";
}
