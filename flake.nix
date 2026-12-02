{
  description = "ampersand's NixOS - dendritic flake (spicy-niri, CachyOS kernel, disko + lanzaboote)";

  nixConfig = {
    extra-substituters = [
      "https://niri.cachix.org"
      "https://cache.lantian.pub/lantian"
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "niri.cachix.org-1:Xfjzn4R91yzPPQd4r7s06DH7gvz/OEApKd68GYcIQwM="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  # Inputs are tack pins: see .tack/pins.toml (lock: .tack/pins.lock.json).
  # Update with `tack update`; `nix flake update` no longer manages them.
  outputs =
    { self, ... }:
    let
      pins = (import ./.tack) { };
      # flake-parts builds `inputs'` (and the default perSystem `pkgs`) from
      # `self.inputs`, which is empty now. Give it the pins.
      inputs = pins // {
        self = self // {
          inputs = pins;
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        (inputs.import-tree ./modules)
      ];
    };
}
