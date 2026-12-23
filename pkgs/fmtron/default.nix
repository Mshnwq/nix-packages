{ rustPlatform, fetchFromGitHub }:
rustPlatform.buildRustPackage {
  pname = "fmtron";
  version = "git-d840b89";
  src = fetchFromGitHub {
    owner = "barafael";
    repo = "fmtron";
    rev = "d840b89f20d9aa6d0428ad9ce409ca71eb163bd2";
    hash = "sha256-26d9yA0WVcSwCfnR4Lalckde5IWlwWZBY2aBVGH2G0k=";
  };
  cargoHash = "sha256-Y9eb2Q3zf3xI0uTmLQBIV4gWhsXXmybIa1gwfzFEils=";
}
