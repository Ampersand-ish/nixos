# App group "comms". The package list is home.comms in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-comms =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.comms;
    };
}
