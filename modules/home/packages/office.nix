# App group "office". The package list is home.office in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-office =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.office;
    };
}
