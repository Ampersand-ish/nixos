# Nix daemon settings, binary caches, nh (nix helper) as the rebuild/cleanup front-end, tack for input pins.
{ ... }:
{
  flake.modules.nixos.nix =
    { pkgs, lib, ... }:
    {
      nix = {
        channel.enable = false;
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          auto-optimise-store = true;
          trusted-users = [
            "root"
            "@wheel"
          ];
          substituters = [
            "https://cache.nixos.org"
            "https://niri.cachix.org"
            "https://cache.lantian.pub/lantian"
            "https://nix-community.cachix.org"
          ];
          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            "niri.cachix.org-1:Xfjzn4R91yzPPQd4r7s06DH7gvz/OEApKd68GYcIQwM="
            "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          ];
        };
      };

      programs.nh = {
        enable = true;
        flake = lib.mkDefault "/home/ampersand/Desktop/nixos";
        clean = {
          enable = true;
          dates = "weekly";
          extraArgs = "--keep 5 --keep-since 7d";
        };
      };

      # Flake inputs are tack pins (.tack/pins.toml); `tack update` replaces
      # `nix flake update`. The package comes from the overlay (tack pin).
      programs.tack.enable = true;

      # LazyVim/Mason and other prebuilt binaries need a dynamic loader.
      programs.nix-ld = {
        enable = true;
        libraries = (import ../../packages.nix pkgs).extra.nix-ld;
      };

      environment.systemPackages = (import ../../packages.nix pkgs).system.nix;
    };
}
