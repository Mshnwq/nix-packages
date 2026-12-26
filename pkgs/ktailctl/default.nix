# KTailctl (Tailscale GUI) from its GitHub releases, ahead of nixpkgs (0.22.4 on
# 2026-12-23). To update: change version, set both hashes to lib.fakeHash, build,
# copy the real ones in. Once nixpkgs has that version, delete this package.
{
  ktailctl,
  fetchFromGitHub,
  fetchGoModules,
  kdePackages,
  mesa,
}:
ktailctl.overrideAttrs (
  old:
  let
    version = "0.23.1";
    src = fetchFromGitHub {
      owner = "f-koehler";
      repo = "KTailctl";
      tag = "v${version}";
      hash = "sha256-kW3T8MCIYUF75zjvXF3FEH9IOL6CQF5r7UMtpqeBuR4=";
    };
    goModules = fetchGoModules {
      pname = "ktailctl-go-wrapper";
      inherit src version;
      modRoot = "src/tailscale/wrapper";
      hash = "sha256-XfO1NUS9AIX02t+s150tHIC0N/NcOE7t4IVGmW2tdnc=";
    };
  in
  {
    inherit version src goModules;
    # New dependency in 0.23.
    buildInputs = old.buildInputs ++ [ kdePackages.threadweaver ];
    postPatch = ''
      cp -r --reflink=auto ${goModules} src/tailscale/wrapper/vendor
    '';
    # For sandboxes: the GPU driver and Qt theme plugins have to match this
    # build's glibc and Qt. passthru does not change the store path.
    passthru = (old.passthru or { }) // {
      inherit mesa kdePackages;
    };
  }
)
