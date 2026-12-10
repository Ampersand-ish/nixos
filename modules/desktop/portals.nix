# xdg-desktop-portal backends for niri: gtk (general), gnome (screencast), gnome-keyring (secrets).
{ ... }:
{
  flake.modules.nixos.portals =
    { pkgs, ... }:
    {
      xdg.portal = {
        enable = true;
        extraPortals = (import ../../packages.nix pkgs).extra.portals;
        config.niri = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
          "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
        };
      };
    };
}
