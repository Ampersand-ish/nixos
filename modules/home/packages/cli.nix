# App group "cli". The package list is home.cli in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-cli =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.cli;
    };
}
