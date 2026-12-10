# App group "dev". The package list is home.dev in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-dev =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.dev;
    };
}
