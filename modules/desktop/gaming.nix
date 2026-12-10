# Steam + compat tools (Proton-GE, Proton-CachyOS), gamemode, gamescope, protontricks.
# Equivalent of cachyos-gaming-meta; launchers/wine are user packages (home.gaming in packages.nix).
{ inputs, ... }:
{
  flake.modules.nixos.gaming =
    { pkgs, ... }:
    {
      programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
        protontricks.enable = true;
        # proton-cachyos disabled: upstream nix-proton-cachyos has a stale tarball hash (re-released upstream).
        # To enable it, add this to the list:
        # ++ [ inputs.nix-proton-cachyos.packages.${pkgs.stdenv.hostPlatform.system}.proton-cachyos ]
        extraCompatPackages = (import ../../packages.nix pkgs).extra.steam-compat;
        extraPackages = (import ../../packages.nix pkgs).extra.steam;
      };
      programs.gamemode = {
        enable = true;
        settings.general.renice = 10;
      };
      programs.gamescope.enable = true;
      hardware.steam-hardware.enable = true;
      fonts.packages = (import ../../packages.nix pkgs).fonts.gaming;
    };
}
