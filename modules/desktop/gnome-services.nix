# Desktop plumbing the GNOME apps expect (gvfs, udisks2, dconf, thumbnails).
{ ... }:
{
  flake.modules.nixos.gnome-services =
    { pkgs, ... }:
    {
      services.gvfs.enable = true;
      services.udisks2.enable = true;
      programs.dconf.enable = true;
      services.gnome.sushi.enable = true;
      services.accounts-daemon.enable = true;
      environment.systemPackages = (import ../../packages.nix pkgs).system.gnome-services;
    };
}
