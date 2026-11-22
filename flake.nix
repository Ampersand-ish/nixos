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

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Zotero 10.0.4 in nixpkgs builds Zotero's Firefox-based runtime from ESR
    # 153, but Zotero 10.0.4's omni.ja patch script only supports ESR 140 (the
    # AboutTranslations actor was refactored in ActorManagerParent.sys.mjs),
    # so the build fails. Pin to the last nixos-unstable rev where Zotero
    # (10.0.2, ESR 140) built. Drop once nixpkgs adapts Zotero to ESR 153.
    nixpkgs-zotero.url = "github:NixOS/nixpkgs/545c226a9af7f59fba5c3873f7c6a65e014c8f5f";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree.url = "github:vic/import-tree";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-shell = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # DankMaterialShell (tracks the latest release tag via the stable branch).
    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # DankSearch (dsearch): fast file search backing the DMS launcher.
    danksearch = {
      url = "github:AvengeMedia/danksearch";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Proton-CachyOS (community package; auto-tracks CachyOS releases).
    nix-proton-cachyos = {
      url = "github:kimjongbing/nix-proton-cachyos";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Deliberately NOT following nixpkgs: overlays.pinned must match the
    # nixpkgs the kernels were built against to hit the lantian binary cache.
    # Was pinned to b1332396 (kernel 7.2.8) to avoid display blanking on 7.3.1.
    # Pin to that rev again if the blanking comes back.
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    # SolidCraft: parametric 3D CAD in Rust; upstream flake builds it from source.
    # Pinned to the stable tag (GitHub "Latest" is often a prerelease). Bump the tag to update.
    solidcraft = {
      url = "github:tangency-labs/solidcraft/v0.45.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # CachyOS-Settings as a standalone NixOS module (sysctl, udev, systemd, ZRAM, THP, I/O).
    cachyos-settings = {
      url = "github:Daaboulex/cachyos-settings-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # spicy-niri: losnoco's niri fork + its smithay fork (sibling path dep).
    niri-spicy-src = {
      url = "github:losnoco/niri/spicy-main";
      flake = false;
    };
    smithay-spicy-src = {
      url = "github:losnoco/smithay/spicy-master";
      flake = false;
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        (inputs.import-tree ./modules)
      ];
    };
}
