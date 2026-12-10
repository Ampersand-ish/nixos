{ ... }:
{
  flake.modules.nixos.printing =
    { pkgs, ... }:
    {
      services.printing = {
        enable = true;
        drivers = (import ../../packages.nix pkgs).extra.printing;
      };
      hardware.sane.enable = true;
    };
}
