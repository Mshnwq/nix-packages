---
name: code-map
description: Layout, commands and conventions of the devenv-init repo. Read before locating or adding a script, package or CI job here.
---

# devenv-init code map

Flake (`x86_64-linux` only) with helper scripts and extra packages for devenv
shells. CI builds it and pushes to `mshnwq.cachix.org`.

## Layout

| Path | What |
| --- | --- |
| `flake.nix` | nixpkgs input and outputs only; no package definitions |
| `flake.lock` | Pins nixpkgs, which fixes the store paths CI pushes |
| `pkgs/default.nix` | Package list, i.e. `packages.x86_64-linux.*` |
| `pkgs/scripts/` | `packages.default`: installs and wraps `bin/` |
| `pkgs/glim/`, `pkgs/glim-unwrapped/` | Config wrapper, and the binary it runs |
| `pkgs/{fmtron,mermaid-ascii,merman,mercat,sparta,dclint,kcaster,ktailctl}/` | Upstream tools at pinned commits |
| `pkgs/dev-mcp-nixos/` | stdio MCP command that shares one mcp-nixos between all Claudes; script and package |
| `archive/` | Retired packages, not built or exposed (markdown-oxide) |
| `pkgs/scout/` | Ephemeral `docker scout`; also `apps.scout` |
| `bin/dev-*` | Scripts run in a shell (greeting, compose, helm, CI lint) |
| `bin/init-*` | Scripts that scaffold files into a project |
| `.github/workflows/packages.yml` | Build matrix, cachix push and pin |
| `devenv.nix`, `devenv.yaml` | This repo's own shell (nixfmt hook) |

## Commands

| Task | Command |
| --- | --- |
| Evaluate everything | `nix flake check --no-build` |
| Build one package | `nix build .#<name>` |
| Format | `nixfmt --width=80 <files>` |
| Bump nixpkgs | `nix flake update` (every package rebuilds) |

## Conventions

- New script: executable in `bin/`, packaged automatically. Runtime tools it
  needs go in the `makeBinPath` list of `pkgs/scripts/default.nix`.
- New package: `pkgs/<name>/default.nix` (callPackage style), a line in
  `pkgs/default.nix`, and an entry in the matrix of `packages.yml`.
- `bin/init-s3` is sourced, so it is not wrapped. `.init-s3-wrapped` is a
  symlink to it, kept because other repos' `enterShell` sources that name.
- Flakes only see git-tracked files: `git add` new ones before building.
- New language in `dev-greet`: add a `case` in `get_version`.

## Where to look

- Usage and script reference: `README.md`; known gaps: its TODO section.
- A consumer compiles instead of downloading: its `devenv.yaml` overrides
  `devenv-init`'s nixpkgs with `follows`, so its store paths differ from CI's.
