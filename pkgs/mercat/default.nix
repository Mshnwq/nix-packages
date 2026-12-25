{
  stdenv,
  fetchFromGitHub,
  fetchFromGitea,
  fetchzip,
  linkFarm,
  zig,
}:
let
  github =
    owner: repo: rev: hash:
    fetchFromGitHub {
      inherit
        owner
        repo
        rev
        hash
        ;
    };
  codeberg =
    repo: rev: hash:
    fetchFromGitea {
      domain = "codeberg.org";
      owner = "ziglang";
      inherit repo rev hash;
    };

  # The build is offline, so every dependency in the build.zig.zon files (and
  # theirs) is fetched here. Each name is the `.hash` field next to its URL.
  deps = linkFarm "mercat-zig-deps" {
    "koino-0.1.0-S9LuWtcZBgD-tBiVLXlLm0NhadEZ3LSFxd1CkGLhsfP4" =
      github "cataggar" "koino" "181a77a44ed6d0b85dc1dc72c3d9703e7774c946"
        "sha256-FBp7LwmQN10zo9jphEa6rhBcxay5u4+QuFfdeW4TrcU=";
    "vaxis-0.6.0-BWNV_O8ODQBFLRjA4D0q75pHPh63iPu_v0yhpCwsAMaM" =
      github "rockorager" "libvaxis" "d4c3b3666e0c090e2b5092ca09893c6db15e0b79"
        "sha256-giWiHln+eBYsDBCRSRhn/msCx4IwyiIoWKQH3oBLf0o=";
    "uucode-0.2.0-ZZjBPm6FVgBcY-79AHV8ckQj86z0JwOyVyj89VeZrEiv" =
      github "jacobsandlund" "uucode" "1fb73433bba5d93366c57f23ff2e9d7939746500"
        "sha256-fZTYVFN0N10R0Ty+3tpMkTLqEBq4tTpkBK6G1m6VgmY=";
    "clap-0.12.0-oBajB4XpAQCF1WRKnD5KOKPsnwwT_NNdAJ7Ww3irYJac" =
      github "Hejsil" "zig-clap" "05faf3905e8548f5cc269a8836e154065e70128d"
        "sha256-8d5Rs7mwjSSr3qA0MpanIBo7ZbgAwm3u12/j0JhnZNg=";
    "zigimg-0.1.0-8_eo2sBLGACBebrhQZUwRliZNSUyDn6szp99eip_6-Rw" =
      github "zigimg" "zigimg" "734fa919fb15b7917d4eb124f53600348f4ffa30"
        "sha256-BT1kLSbTwTMEZ2C9cirNzodfPUoeWzUWnELW/LpI0w4=";
    "translate_c-0.0.0-Q_BUWo5NBwB68fI9lsRU6WtgtSy9jS5M3hCFAjSrnY78" =
      codeberg "translate-c" "5c31f38abf3aba28535ea545a2f393716c553d2c"
        "sha256-wEqsqRJdc6kelv2Zb3PV+4cVhhXQ9+szv33Y/56yQuc=";
    "aro-0.0.0-JSD1QhOCNwCW5o94op15fl8SHmCMJbBf1cSWXUcpicml" =
      codeberg "arocc" "0871ead15c976711d98d302a601af3568703ee51"
        "sha256-pjCWNIf6EiKjllGxAWXgx+AnCXymyWQPXtGwx6m7aw0=";
    "N-V-__8AADe4kwB9hEkHETeVuGKdlsEikdwt4FojK8ZhPtg5" = fetchzip {
      urls = [
        "https://ftp.exim.org/pub/pcre/pcre-8.45.tar.gz"
        "https://downloads.sourceforge.net/project/pcre/pcre/8.45/pcre-8.45.tar.gz"
      ];
      hash = "sha256-sVtda/UUn2z1MSdn0QjCVtDZ68rmEzmRjqSNTdiZ5t4=";
    };
  };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "mercat";
  version = "0.4.0";
  src =
    github "tawago" "mercat" "v${finalAttrs.version}"
      "sha256-D0r4JI4y1HTsfP6RR3FppTuiD1s3T0vtY0siwMCCYLw=";
  nativeBuildInputs = [ zig ];
  zigBuildFlags = [
    "--system"
    "${deps}"
  ];
  meta.mainProgram = "mercat";
})
