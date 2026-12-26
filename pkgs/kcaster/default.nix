# Adapted from nix/package.nix in Mshnwq/kcaster, with the source fetched by tag.
# The repo is private: CI adds the source to the store before building (see the
# workflow), so nothing here downloads it. The binary it pushes is public.
# On a bump: version and hash, and check that file for new dependencies.
{
  lib,
  fetchFromGitHub,
  haskell,
  haskellPackages,
  makeFontsConf,
  dejavu_fonts,
  cairo,
  libxkbcommon,
  pango,
  wayland,
}:
let
  version = "1.1.2";
  libraries = [
    wayland
    cairo
    pango
    libxkbcommon
  ];
  package =
    { mkDerivation }:
    mkDerivation {
      pname = "kcaster";
      inherit version;
      src = fetchFromGitHub {
        owner = "Mshnwq";
        repo = "kcaster";
        tag = "v${version}";
        hash = "sha256-AU7qS6IstAXHKZruJRyrmWs4L7XA78DmTayVt/1irrw=";
      };
      isLibrary = false;
      isExecutable = true;
      # Every Haskell dependency ships with GHC, so there are none to list.
      executablePkgconfigDepends = libraries;
      testPkgconfigDepends = libraries;
      # The overlay tests draw text, and the sandbox has no fonts of its own.
      preCheck = ''
        export HOME=$TMPDIR
        export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}
      '';
      description = "Keystroke visualizer for Wayland and the terminal";
      homepage = "https://github.com/Mshnwq/kcaster";
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
      mainProgram = "kcaster";
    };
in
# Without this the result would keep all of GHC alive.
haskell.lib.compose.justStaticExecutables (
  haskellPackages.callPackage package { }
)
