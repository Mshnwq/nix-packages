# Hard rules

- Never build packages on this machine (`nix build`, `nix run`, `nix develop` or
  anything else that compiles, including test builds to verify a change). It has
  crashed the system. CI builds and caches them
  (`.github/workflows/packages.yml`).
