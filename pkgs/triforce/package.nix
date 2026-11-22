# Triforce: native PC port (static recompilation) of Zelda: Ocarina of Time.
# The AppImage is the builder/launcher: it builds the game from your own dump
# into ~/.local/share. Bump version + hash here to update.
{
  lib,
  appimageTools,
  fetchurl,
}:
let
  pname = "triforce";
  version = "0.6.0";
  src = fetchurl {
    url = "https://git.triforceproject.com/triforce/downloads/releases/download/v${version}/Triforce-v${version}-x86_64.AppImage";
    hash = "sha256-rp597i7e6ajevys5s6dIadvFQyeeXWwh66t6x56anAI=";
  };
  contents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  # The launcher (Photino) needs these three. If one is missing, it exits 4 and
  # the classic builder fallback closes with no message.
  extraPkgs =
    pkgs: with pkgs; [
      webkitgtk_4_1
      libnotify
      glib-networking
    ];

  extraInstallCommands = ''
    install -Dm444 ${contents}/hookshot-builder.desktop $out/share/applications/triforce.desktop
    substituteInPlace $out/share/applications/triforce.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
    install -Dm444 ${contents}/hookshot.png $out/share/pixmaps/hookshot.png
  '';

  meta = {
    description = "Native PC port of Zelda: Ocarina of Time (bring your own game files)";
    homepage = "https://triforceproject.com";
    license = lib.licenses.gpl3Plus;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = pname;
  };
}
