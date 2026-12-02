# Savage Wind: native PC port (static recompilation) of Zelda: Breath of the Wild.
# Bring your own game dump. Data lives in ~/.local/share/savagewind; the in-app
# updater cannot replace a store path. The AppImage and its version come from the
# `savage-wind` tack pin (see modules/flake/overlays.nix); update with
# `tack update savage-wind`.
{
  lib,
  appimageTools,
  src,
  version,
}:
let
  pname = "savage-wind";
  contents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    ln -s $out/bin/${pname} $out/bin/savagewind
    install -Dm444 ${contents}/savagewind.desktop $out/share/applications/savagewind.desktop
    install -Dm444 ${contents}/savagewind.png $out/share/pixmaps/savagewind.png
  '';

  meta = {
    description = "Native PC port of Zelda: Breath of the Wild (bring your own game files)";
    homepage = "https://github.com/Revivedx/SavageWindRecomp";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "savagewind";
  };
}
