# Development shells: `nix develop` (nix tooling), `nix develop .#python`, `.#rust`, `.#tauri`, `.#qt6`.
# Qt shells use the nixpkgs-manual pattern (wrapQtAppsHook + re-exec'd bash) so QT_PLUGIN_PATH/QML paths are set.
{ ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      qtLibs = with pkgs.qt6; [
        qtbase
        qtdeclarative
        qtwayland
        qtsvg
        qttools
        qtmultimedia
        qt5compat
      ];
      qtShellHook = ''
        bashdir=$(mktemp -d)
        makeWrapper "$(type -p bash)" "$bashdir/bash" "''${qtWrapperArgs[@]}"
        exec "$bashdir/bash"
      '';
      pythonEnv = pkgs.python3.withPackages (
        ps: with ps; [
          pip
          ipython
          numpy
          scipy
          matplotlib
          pandas
          requests
          pyqt6
          pyside6
          pytest
          black
          ruff
        ]
      );
    in
    {
      devShells = {
        default = pkgs.mkShell {
          packages = with pkgs; [
            nixfmt
            nil
            nix-output-monitor
            nvd
            sops
            age
            ssh-to-age
            deadnix
            statix
          ];
        };

        python = pkgs.mkShell {
          packages =
            with pkgs;
            [
              pythonEnv
              uv
              pyright
            ]
            ++ qtLibs;
          nativeBuildInputs = with pkgs; [
            qt6.wrapQtAppsHook
            makeWrapper
          ];
          shellHook = qtShellHook;
        };

        rust = pkgs.mkShell {
          packages =
            with pkgs;
            [
              rustc
              cargo
              clippy
              rustfmt
              rust-analyzer
              cargo-watch
              cargo-edit
              pkg-config
              openssl
              cmake
            ]
            ++ qtLibs; # cxx-qt / qmetaobject users get Qt6 via pkg-config
          nativeBuildInputs = with pkgs; [
            qt6.wrapQtAppsHook
            makeWrapper
          ];
          RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
          shellHook = qtShellHook;
        };

        # Tauri v2 apps (Rust backend + WebKitGTK webview): `nix develop ~/nixos#tauri`.
        tauri = pkgs.mkShell {
          packages = with pkgs; [
            rustc
            cargo
            clippy
            rustfmt
            rust-analyzer
            nodejs
            pkg-config
            openssl
            dbus
            glib
            gtk3
            libsoup_3
            webkitgtk_4_1
            librsvg
            cairo
            pango
            gdk-pixbuf
            atk
            xdotool
          ];
          RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
          shellHook = ''
            export XDG_DATA_DIRS="${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}:$XDG_DATA_DIRS"
          '';
        };

        qt6 = pkgs.mkShell {
          packages =
            with pkgs;
            [
              cmake
              ninja
              gcc
              gdb
              pkg-config
              qtcreator
              kdePackages.qtdoc
            ]
            ++ qtLibs;
          nativeBuildInputs = with pkgs; [
            qt6.wrapQtAppsHook
            makeWrapper
          ];
          shellHook = qtShellHook;
        };
      };
    };
}
