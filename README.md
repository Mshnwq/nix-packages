# devenv-init

Helper scripts and a few extra packages for [devenv](https://devenv.sh)
shells. The devenv-templates collection pulls this in as an input. The flake
targets `x86_64-linux` only. CI builds every package and pushes it to
`mshnwq.cachix.org`.

## Use it in a devenv project

```yaml
# devenv.yaml
inputs:
  devenv-init:
    url: github:mshnwq/devenv-init
```

```nix
# devenv.nix
{ pkgs, inputs, ... }:
{
  cachix.pull = [ "mshnwq" ];
  packages = [ inputs.devenv-init.packages.${pkgs.system}.default ];
  enterShell = "dev-greet python";
}
```

Don't add `inputs.nixpkgs.follows`: it changes the store paths, so nothing
matches the cache and the tools compile locally.

## Scripts (`packages.default`)

Every file in `bin/` is installed and, except `init-s3`, wrapped so that
`gibo`, `bat`, `jq` and `curl` are on its `PATH`.

| Script               | What it does                                                                  |
| -------------------- | ----------------------------------------------------------------------------- |
| `dev-greet <lang>`   | Banner with the toolchain version, run from `enterShell`                      |
| `dev-help`           | Reads `name<TAB>description` lines on stdin and draws a table (the `help` script) |
| `dev-compose`        | `[-f FILE] up\|down` with docker compose, docker-compose or podman-compose   |
| `dev-compose-tar`    | Builds a compose service and saves its image to `.docker/<name>.tar`          |
| `dev-helm-generate`  | Renders `values-*.yaml` to `output/`; `-p` splits manifests into `tmpcharts/` |
| `dev-helm-unit-test` | Runs helm-unittest per test file, regenerating its snapshot                   |
| `dev-gitlab-ci-lint` | Lints CI files with the GitLab API (`--token`/`--project-id` or `GITLAB_TOKEN`/`GITLAB_PROJECT_ID`) |
| `init-container`     | `docker`/`podman build` with `--image-name` and `--dockerfile`                |
| `init-docker`        | Writes a starter `Dockerfile` and `.dockerignore` (`python`, `node [--multi-stage]`) |
| `init-gitignore`     | Appends a gibo template plus the devenv ignores (`helm` also writes `.helmignore`) |
| `init-s3`            | Sourced (`source init-s3`), not run: writes mc/aws/stu configs from `S3_*` vars into `$DEVENV_STATE` |
| `init-github-ci`, `init-gitlab-ci` | Placeholders                                                    |

Each script prints its usage with `-h` or on a bad argument.

## Other outputs

| Output                    | What it is                                                         |
| ------------------------- | ------------------------------------------------------------------ |
| `packages.glim`           | [glim](https://github.com/junkdog/glim) wrapper that reads `GLIM_TOKEN` and `GLIM_FILTER` from the env or `.env` |
| `packages.fmtron`         | [fmtron](https://github.com/barafael/fmtron)                       |
| `packages.mermaid-ascii`  | [mermaid-ascii](https://github.com/AlexanderGrooff/mermaid-ascii) draws Mermaid graphs as text |
| `packages.merman`         | [merman](https://github.com/Latias94/merman) renders Mermaid to SVG, PNG, PDF or text (`merman-cli`) |
| `packages.mercat`         | [mercat](https://github.com/tawago/mercat) terminal Mermaid renderer |
| `packages.sparta`         | [SPARTA](https://github.com/sparta/sparta) DSMC simulator          |
| `packages.dclint`         | [dclint](https://github.com/zavoloklom/docker-compose-linter) lints Docker Compose files |
| `packages.ktailctl`       | [KTailctl](https://github.com/f-koehler/KTailctl), a Tailscale GUI |
| `packages.btop`           | [btop](https://github.com/aristocratos/btop) 1.4.7, without the 1.4.8 memory runaway |
| `packages.kcaster`        | [kcaster](https://github.com/Mshnwq/kcaster) shows the keys you press |
| `packages.dev-mcp-nixos`  | `dev-mcp-nixos`, one shared [mcp-nixos](https://github.com/utensils/mcp-nixos) server for all repos (see below) |
| `apps.scout`              | Ephemeral `docker scout` (plugin downloaded into `./.docker`)      |

## Shared `nixos` MCP server

```nix
# devenv.nix
claude.code.mcpServers.nixos = {
  type = "stdio";
  command = lib.getExe inputs.devenv-init.packages.${pkgs.stdenv.hostPlatform.system}.dev-mcp-nixos;
  # args = [ "--idle" "5m" ];
};
```

Each Claude runs this small command, which passes its requests to one mcp-nixos
for all repos. The first request starts that server, and it stops after a minute
without any. `dev-mcp-nixos -h` lists the options (port, idle time, memory
limit, unit name). A new version or new options apply after
`systemctl --user stop mcp-nixos.socket mcp-nixos.service`.

## Layout

```
flake.nix, flake.lock           inputs and outputs only
bin/                            the scripts
pkgs/default.nix                package list
pkgs/<name>/default.nix         one package each
archive/                        retired packages, not built
.github/workflows/packages.yml  build, push to cachix
.claude/skills/code-map/        code map
```

## Development

`devenv shell` gives a shell with a `nixfmt` git hook.

- **Add a script**: drop an executable into `bin/`. It's packaged automatically.
- **Add a package**: create `pkgs/<name>/default.nix`, list it in
  `pkgs/default.nix` and in the matrix of `.github/workflows/packages.yml`.

CI runs on pushes to `main` that touch the flake, `bin/`, `pkgs/` or the
workflow, and by hand. Pull requests build without pushing. The last 3 builds
of each package are pinned in the cache.

## TODO

Left over from the 2026-12 cleanup.

- [ ] **`dev-gitlab-ci-lint` is still marked broken.** It was never tested
      against the API after the cleanup. Suspects: GitLab resolves
      `include: local:` from the remote branch, not your working copy, and
      merging several `--files` into one document can duplicate top-level
      keys.
- [ ] **`dev-compose-tar`** gets the image name from "Successfully tagged",
      which `docker compose` with BuildKit doesn't print (podman-compose
      does). Try `compose config --images`.
- [ ] **`init-docker`** ("MEH"): the Python Dockerfile uses
      pip + `requirements.txt`, while the python template uses uv.
- [ ] **`init-github-ci` / `init-gitlab-ci`** are placeholders that only
      print TODO.
- [ ] **Shared devenv module**: export one with the `help` script and the
      `dev-greet` enterShell, so the templates can drop their copied
      `scripts.help` block.
