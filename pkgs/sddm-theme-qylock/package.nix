# One SDDM theme from Darkkal44/qylock (Qt6). Pick it with `theme` (a directory
# name under themes/ upstream, e.g. pixel-sakura, enfield, pixel-coffee).
# The video themes need Qt5Compat.GraphicalEffects and QtMultimedia in SDDM's
# extraPackages (see modules/desktop/sddm.nix). Bump rev + hash to update.
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  theme ? "pixel-sakura",
}:
stdenvNoCC.mkDerivation {
  pname = "sddm-theme-qylock-${theme}";
  version = "0-unstable-2026-11-04";

  src = fetchFromGitHub {
    owner = "Darkkal44";
    repo = "qylock";
    rev = "c2933f27b655a999911e6699e1b2c67e59cbd428";
    hash = "sha256-uTPmmZ/khZVpImOGqgFKPqMtJ1M/GGvQxLsQ7Dk60JQ=";
  };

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
