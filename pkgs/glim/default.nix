{ writeShellApplication, glim-unwrapped }:
writeShellApplication {
  name = "glim";
  text = ''
    # devenv's dotenv already exports these; outside it, read .env
    if [ -z "''${GLIM_TOKEN:-}" ] && [ -f .env ]; then
      set -a
      # shellcheck disable=SC1090
      . <(grep -E '^(export )?GLIM_(TOKEN|FILTER)=' .env || true)
      set +a
    fi
    # the config holds the token: keep it out of the store and
    # delete it on exit (so no exec)
    config=$(mktemp)
    trap 'rm -f "$config"' EXIT
    cat >"$config" <<EOF
    gitlab_url = "https://gitlab.com/api/v4"
    gitlab_token = "''${GLIM_TOKEN:-}"
    search_filter = "''${GLIM_FILTER:-}"
    animations = true
    EOF
    ${glim-unwrapped}/bin/glim --config "$config" "$@"
  '';
}
