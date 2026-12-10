# One SDDM theme from Darkkal44/qylock (Qt6). Pick it with `theme` (a directory
# name under themes/ upstream, e.g. pixel-sakura, enfield, pixel-coffee).
# The video themes need Qt5Compat.GraphicalEffects and QtMultimedia in SDDM's
# extraPackages (see modules/desktop/sddm.nix). The source and its version come
# from the `qylock-src` tack pin (see modules/flake/overlays.nix); update with
# `tack update qylock-src`.
{
  lib,
  stdenvNoCC,
  src,
  version,
  theme ? "pixel-sakura",
}:
stdenvNoCC.mkDerivation {
  pname = "sddm-theme-qylock-${theme}";
  inherit src version;

  dontBuild = true;
  installPhase = ''
    test -f themes/${theme}/Main.qml || { echo "qylock: no theme '${theme}'" >&2; exit 1; }
    mkdir -p $out/share/sddm/themes
    cp -r themes/${theme} $out/share/sddm/themes/${theme}
  '';

  passthru.themeName = theme;

  meta = {
    description = "qylock SDDM theme (${theme})";
    homepage = "https://github.com/Darkkal44/qylock";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
