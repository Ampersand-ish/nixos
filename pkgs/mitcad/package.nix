# Mitcad: open-source parametric 3D CAD (Qt 6 + Open CASCADE), https://mitcad.org.
# Upstream ships only an AppImage for Linux. The in-app updater cannot replace
# a store path. The AppImage and its version come from the `mitcad` tack pin
# (see modules/flake/overlays.nix); update with `tack update mitcad`.
{
  lib,
  appimageTools,
  runtimeShell,
  src,
  version,
}:
let
  pname = "mitcad";
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  # AppRun sends `mitcad cli <args>` to the bundled mitcad-cli (also the MCP
  # server: `mitcad-cli mcp`). Expose it under its own name.
  extraInstallCommands = ''
    cat > $out/bin/mitcad-cli <<EOF
    #!${runtimeShell}
    exec $out/bin/mitcad cli "\$@"
    EOF
    chmod +x $out/bin/mitcad-cli

    install -Dm444 ${contents}/usr/share/applications/mitcad.desktop -t $out/share/applications
    install -Dm444 ${contents}/usr/share/mime/packages/mitcad.xml -t $out/share/mime/packages
    cp -r ${contents}/usr/share/icons $out/share/icons
  '';

  meta = {
    description = "Parametric 3D CAD with a design history";
    homepage = "https://mitcad.org";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = pname;
  };
}
