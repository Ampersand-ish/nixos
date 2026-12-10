# App group "media". The package list is home.media in packages.nix.
{ ... }:
{
  flake.modules.homeManager.pkgs-media =
    { pkgs, ... }:
    {
      home.packages = (import ../../../packages.nix pkgs).home.media;
    };
}
