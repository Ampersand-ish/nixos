# Savage Wind: native PC port (static recompilation) of Zelda: Breath of the Wild.
# Bring your own game dump. Data lives in ~/.local/share/savagewind; the in-app
# updater cannot replace a store path, so bump version + hash here instead.
{
  lib,
  appimageTools,
  fetchurl,
}:
let
  pname = "savage-wind";
  version = "0.6.0-alpha.6";
  src = fetchurl {
    url = "https://github.com/Revivedx/SavageWindRecomp/releases/download/v${version}/Savage_Wind-${version}-x86_64.AppImage";
    hash = "sha256-sGMRb17ldRXrvK0SqidrGUqONJu0TVB87YQX30ttj9c=";
  };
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
