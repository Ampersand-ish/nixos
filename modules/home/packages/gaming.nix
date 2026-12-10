# App group "gaming". The package list is home.gaming in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-gaming =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.gaming;
    };
}
