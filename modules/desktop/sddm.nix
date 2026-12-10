# SDDM (Wayland) with a qylock theme; niri is the default session.
# Change `theme` in the let below to any qylock themes/ directory name.
# The vendored "field" theme stays in pkgs/sddm-theme-field to switch back.
{ ... }:
{
  flake.modules.nixos.sddm =
    { pkgs, ... }:
    let
      qylock = pkgs.sddm-theme-qylock.override { theme = "pixel-sakura"; };
    in
    {
      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
        package = pkgs.kdePackages.sddm;
        theme = qylock.themeName;
        extraPackages = (import ../../packages.nix pkgs).extra.sddm;
      };
      services.displayManager.defaultSession = "niri";
      environment.systemPackages = [ qylock ];
    };
}
