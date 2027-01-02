# Not in bin/: packages.default would then pull in mcp-nixos for everyone.
# systemctl and systemd-run come from the host on purpose.
{
  writeShellApplication,
  coreutils,
  curl,
  gnused,
  jq,
  mcp-nixos,
}:
writeShellApplication {
  name = "dev-mcp-nixos";
  runtimeInputs = [
    coreutils
    curl
    gnused
    jq
    mcp-nixos
  ];
  text = builtins.readFile ./dev-mcp-nixos;
}
