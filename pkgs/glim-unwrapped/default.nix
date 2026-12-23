{
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  openssl,
}:
rustPlatform.buildRustPackage {
  pname = "glim";
  version = "git-cd53dae";
  src = fetchFromGitHub {
    owner = "junkdog";
    repo = "glim";
    rev = "cd53dae9985c16c49172ad0583fc2e4e2fe223dc";
    hash = "sha256-yAymON+o2slcyCpEq5prkffUelW5jV3I9JSJuQc6+jc=";
  };
  cargoHash = "sha256-9DxUgv10cSsTlwqTJWtNxcd/hbS6pGZ+XCPjL1wbCh8=";
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];
}
