# Aptos font family by Microsoft. The zip file comes from the `aptos-fonts`
# tack pin (see modules/flake/overlays.nix).
{
  lib,
  stdenvNoCC,
  unzip,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "aptos-fonts";
  version = "1.0";
  inherit src; # the zip file
  nativeBuildInputs = [ unzip ];
  dontUnpack = true;
  installPhase = ''
    mkdir -p $out/share/fonts/truetype/aptos
    unzip -j $src '*.ttf' -d $out/share/fonts/truetype/aptos
  '';
  meta = {
    description = "Aptos font family by Microsoft";
    platforms = lib.platforms.all;
  };
}
