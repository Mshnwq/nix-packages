# https://devenv.sh/basics/
{ pkgs, inputs, ... }:
let
  tools = inputs.devenv-init.packages.${pkgs.stdenv.system};
in
{
  # The published tools, downloaded from the cache CI pushes to
  cachix.pull = [ "mshnwq" ];
  packages = [
    tools.default
    tools.glim
    tools.fmtron
  ];

  # https://devenv.sh/reference/options/#dotenvenable
  dotenv.enable = true;
  dotenv.disableHint = true;
  git-hooks.hooks = {
    nixfmt = {
      enable = true;
      settings = {
        width = 80;
      };
    };
  };
}
