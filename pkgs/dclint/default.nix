{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  makeWrapper,
  nodejs,
  typescript,
}:
buildNpmPackage (finalAttrs: {
  pname = "dclint";
  version = "3.1.0";
  src = fetchFromGitHub {
    owner = "zavoloklom";
    repo = "docker-compose-linter";
    tag = "v${finalAttrs.version}";
    hash = "sha256-bHu6EtMeMFrhR0oZYGCG/fd26FGO1JlBMDU8kd2xio4=";
  };
  npmDepsHash = "sha256-N9UiemBlFz88EAdbTazz29YQQGxG3ZYX1tRxhQkEMsE=";
  npmBuildScript = "build";
  nativeBuildInputs = [
    makeWrapper
    typescript
  ];
  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/node_modules/dclint $out/bin
    cp -r . $out/lib/node_modules/dclint
    sed -i 's|"outDir": "./dist"|"outDir": "./lib"|' \
      $out/lib/node_modules/dclint/tsconfig.json
    makeWrapper ${lib.getExe nodejs} $out/bin/dclint \
      --add-flags $out/lib/node_modules/dclint/bin/dclint.cjs
    runHook postInstall
  '';
  meta = {
    description = "Linter for Docker Compose files";
    homepage = "https://github.com/zavoloklom/docker-compose-linter";
    license = lib.licenses.mit;
    mainProgram = "dclint";
  };
})
