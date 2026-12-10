# CAD, EDA, slicing and reference management (Riff/SciDAVis/Picard via flatpak).
{ ... }:
{
  flake.modules.homeManager.pkgs-cad =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        freecad
        openscad
        solidcraft # own package (pkgs/solidcraft), AppImage from tangency-labs/solidcraft
        mitcad # own package (pkgs/mitcad), AppImage from mitcad.org
        kicad
        orca-slicer
        lycheeslicer
        drawio
        inkscape
        zotero
        zmk-studio
      ];
    };
}
