# btop held at 1.4.7: 1.4.8 grows without limit until the OOM killer takes it
# when an arrow key is pressed with the CPU box hidden (`1`, then Down).
# Drop this once a later release passes that check.
{ btop, fetchFromGitHub }:
btop.overrideAttrs (
  finalAttrs: _: {
    version = "1.4.7";
    src = fetchFromGitHub {
      owner = "aristocratos";
      repo = "btop";
      tag = "v${finalAttrs.version}";
      hash = "sha256-3gECGBSWcGTYQkUlD4X2zrxZVvH2x2xfh5zdZ2jJbDQ=";
    };
  }
)
