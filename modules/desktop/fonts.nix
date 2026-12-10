# System fonts (Stylix sets the defaults; this is the installed set).
# The font list is fonts.base in packages.nix.
{ ... }:
{
  flake.modules.nixos.fonts =
    { pkgs, ... }:
    {
      fonts = {
        fontconfig.enable = true;
        enableDefaultPackages = true;
        packages = (import ../../packages.nix pkgs).fonts.base;
      };
    };
}
