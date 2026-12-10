# Bebas Neue by Dharma Type (overlay words). The source and its version come
# from the `bebas-neue-src` tack pin (see modules/flake/overlays.nix).
{
  lib,
  stdenvNoCC,
  src,
  version,
}:
stdenvNoCC.mkDerivation {
  pname = "bebas-neue";
  inherit src version;
  installPhase = ''
    install -Dm444 -t $out/share/fonts/truetype \
      "fonts/BebasNeue(2018)ByDhamraType/ttf/BebasNeue-Regular.ttf"
  '';
  meta = {
    description = "Bebas Neue by Dharma Type (overlay words)";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
