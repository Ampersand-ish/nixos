# OpenCode agent CLI with its config directory kept out-of-store.
{ ... }:
{
  flake.modules.homeManager.opencode =
    { pkgs, ... }:
    {
      home.packages = (import ../../packages.nix pkgs).home.opencode;
      desktop.outOfStore.opencode = "home/opencode";
    };
}
