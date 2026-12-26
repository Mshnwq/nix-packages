{
  rustPlatform,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "merman";
  version = "0.13.1";
  src = fetchFromGitHub {
    owner = "Latias94";
    repo = "merman";
    tag = "v${finalAttrs.version}";
    hash = "sha256-e1dAgYNBeUENYKj0Wy140M65JdSNIkV1mspoRXJifSc=";
  };
  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
  # Only the CLI; the workspace also holds bindings and editor crates.
  cargoBuildFlags = [
    "--package"
    "merman-cli"
  ];
  # Upstream's release profile: LTO, size-optimized, stripped.
  buildType = "dist";
  doCheck = false;
  meta.mainProgram = "merman-cli";
})
