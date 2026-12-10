# System-wide CLI/admin tooling that used to be explicit pacman packages.
{ ... }:
{
  flake.modules.nixos.base-cli =
    { pkgs, ... }:
    {
      environment.systemPackages = (import ../../packages.nix pkgs).system.base-cli;
      documentation = {
        enable = true;
        man.enable = true;
        dev.enable = true;
      };
      services.locate = {
        enable = true;
        package = pkgs.plocate;
      };
      services.logrotate.enable = true;
    };
}
