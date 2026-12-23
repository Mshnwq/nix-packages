# Every file in bin/, wrapped so its dependencies are on PATH.
{
  lib,
  stdenvNoCC,
  makeWrapper,
  gawk,
  gibo,
  bat,
  jq,
  curl,
}:
stdenvNoCC.mkDerivation {
  pname = "dev-init-scripts";
  version = "1.0";
  # Only bin/, so edits elsewhere in the repo don't change the store path.
  src = ../../bin;
  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ gawk ];
  installPhase = ''
    runHook preInstall
    install -Dm755 -t $out/bin ./*
    for f in $out/bin/*; do
      # init-s3 is sourced, so it must not become a wrapper
      [ "$(basename "$f")" = init-s3 ] && continue
      wrapProgram "$f" --prefix PATH : ${
        lib.makeBinPath [
          gibo
          bat
          jq
          curl
        ]
      }
    done
    # Old name, still sourced by existing devenvs
    ln -s init-s3 $out/bin/.init-s3-wrapped
    runHook postInstall
  '';
}
