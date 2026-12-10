# SolidCraft: parametric 3D CAD in Rust (tangency-labs/solidcraft).
# Upstream publishes releases frequently, and a source build links for a long
# time. The AppImage and its version come from the `solidcraft` tack pin
# (see modules/flake/overlays.nix); update with `tack update solidcraft`.
{
  lib,
  appimageTools,
  runtimeShell,
  src,
  version,
}:
let
  pname = "solidcraft";
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  # The app loads these with dlopen: winit (Wayland, xkbcommon), wgpu (EGL,
  # Vulkan) and the file dialogs (libdbus to the desktop portal).
  extraPkgs =
    pkgs: with pkgs; [
      wayland
      libxkbcommon
      libglvnd
      vulkan-loader
      dbus
    ];

  # AppRun can write a desktop entry and a solidcraft-cli script into $HOME.
  # This package installs both, so AppRun must not.
  profile = ''
    export SOLIDCRAFT_NO_DESKTOP_INTEGRATION=1
  '';

  # AppRun starts the bundled solidcraft-cli when SOLIDCRAFT_APPIMAGE_CLI=1.
  # The desktop entries call `solidcraft`, so they need no change.
  extraInstallCommands = ''
    cat > $out/bin/solidcraft-cli <<EOF
    #!${runtimeShell}
    SOLIDCRAFT_APPIMAGE_CLI=1 exec $out/bin/solidcraft "\$@"
    EOF
    chmod +x $out/bin/solidcraft-cli

    install -Dm444 ${contents}/usr/share/applications/*.desktop -t $out/share/applications
    install -Dm444 ${contents}/usr/share/mime/packages/*.xml -t $out/share/mime/packages
    install -Dm444 ${contents}/usr/share/metainfo/*.xml -t $out/share/metainfo
    cp -r ${contents}/usr/share/icons $out/share/icons
  '';

  meta = {
    description = "Rust-native parametric 3D CAD app";
    homepage = "https://github.com/tangency-labs/solidcraft";
    license = with lib.licenses; [
      mit
      asl20
    ];
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = pname;
  };
}
