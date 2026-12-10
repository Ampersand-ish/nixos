# System fonts (Stylix sets the defaults; this is the installed set).
# The sources of the two fonts built here are tack pins (.tack/pins.toml).
{ inputs, ... }:
{
  flake.modules.nixos.fonts =
    { pkgs, ... }:
    {
      fonts = {
        fontconfig.enable = true;
        enableDefaultPackages = true;
        packages = with pkgs; [
          noto-fonts
          noto-fonts-cjk-sans
          noto-fonts-color-emoji
          cantarell-fonts
          dejavu_fonts
          liberation_ttf
          ttf-bitstream-vera
          open-sans
          adwaita-fonts
          undefined-medium # noctalia bar font
          nerd-fonts.jetbrains-mono
          nerd-fonts.iosevka
          nerd-fonts.iosevka-term
          nerd-fonts.meslo-lg
          nerd-fonts.symbols-only
          barlow
          inter
          lora
          poppins
          (stdenvNoCC.mkDerivation {
            pname = "bebas-neue";
            version = "2.000-unstable-${builtins.substring 0 7 inputs._meta.bebas-neue-src.rev}";
            src = inputs.bebas-neue-src;
            installPhase = ''
              install -Dm444 -t $out/share/fonts/truetype \
                "fonts/BebasNeue(2018)ByDhamraType/ttf/BebasNeue-Regular.ttf"
            '';
            meta = {
              description = "Bebas Neue by Dharma Type (overlay words)";
              license = pkgs.lib.licenses.ofl;
              platforms = pkgs.lib.platforms.all;
            };
          })
          (stdenvNoCC.mkDerivation {
            pname = "aptos-fonts";
            version = "1.0";
            src = inputs.aptos-fonts; # the zip file
            nativeBuildInputs = [ unzip ];
            dontUnpack = true;
            installPhase = ''
              mkdir -p $out/share/fonts/truetype/aptos
              unzip -j $src '*.ttf' -d $out/share/fonts/truetype/aptos
            '';
            meta = {
              description = "Aptos font family by Microsoft";
              platforms = pkgs.lib.platforms.all;
            };
          })
        ];
      };
    };
}
