# nixpkgs settings shared by all hosts: unfree predicate + overlays.
{ inputs, config, ... }:
let
  flakeConfig = config;
in
{
  flake.modules.nixos.nixpkgs-config =
    { lib, ... }:
    {
      # ollama-cuda pulls a large CUDA closure with many unfree attr names; a predicate is impractical.
      nixpkgs.config.allowUnfree = true;
      # Zotero runs on a Firefox ESR 140 runtime. nixpkgs marks this runtime
      # as insecure (end-of-life since 2026-10-13). The permit names only
      # this package. Remove it when Zotero moves to a supported runtime.
      nixpkgs.config.allowInsecurePredicate = pkg: lib.getName pkg == "firefox-esr-140-bin-unwrapped";
      nixpkgs.overlays = [
        inputs.niri-flake.overlays.niri
        flakeConfig.flake.overlays.default
      ];
    };
}
