{
  writeShellScriptBin,
  curl,
  gnutar,
  docker,
}:
let
  tag = "1.18.3";
in
writeShellScriptBin "docker-scout-ephemeral" ''
  set -euo pipefail
  PLUGIN_DIR="$PWD/.docker/scout"
  CONFIG_FILE="$PWD/.docker/config.json"
  mkdir -p "$PLUGIN_DIR"
  TAR="$PWD/docker-scout-${tag}.tar.gz"
  BIN="$PLUGIN_DIR/docker-scout"
  if [ ! -x "$BIN" ]; then
    URL="https://github.com/docker/scout-cli/releases/download/v${tag}/docker-scout_${tag}_linux_amd64.tar.gz"
    echo "$URL"
    ${curl}/bin/curl -L "$URL" -o "$TAR"
    mkdir -p "$(dirname "$BIN")"
    ${gnutar}/bin/tar -xf "$TAR" -C "$(dirname "$BIN")" docker-scout
    chmod +x "$BIN"
    rm "$TAR"
  fi

  mkdir -p "$(dirname "$CONFIG_FILE")"
  cat > "$CONFIG_FILE" <<EOF
  {
    "cliPluginsExtraDirs": [
      "$(dirname "$BIN")"
    ]
  }
  EOF
  export DOCKER_CONFIG="$PWD/.docker"
  exec ${docker}/bin/docker "$@"
''
