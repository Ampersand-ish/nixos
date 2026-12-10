# noctalia shell (bar/launcher/lock/idle/notifications/wallpaper). Spawned by
# niri (spawn-at-startup from home/niri/shell-noctalia.kdl), so its systemd
# unit is off.
# Runtime GUI state lives in ~/.local/state/noctalia/settings.toml.
{ ... }:
{
  flake.modules.homeManager.noctalia =
    { pkgs, ... }:
    {
      programs.noctalia = {
        enable = true;
        systemd.enable = false;
        checkConfig = true;
        settings = ../../home/noctalia/config.toml;
      };
      home.packages = (import ../../packages.nix pkgs).home.noctalia;
      stylix.targets.noctalia.enable = false;
      stylix.targets.noctalia-shell.enable = false;
    };
}
