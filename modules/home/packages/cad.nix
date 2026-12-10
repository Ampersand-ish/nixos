# App group "cad". The package list is home.cad in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-cad =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.cad;
    };
}
