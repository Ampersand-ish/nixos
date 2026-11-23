# PipeWire stack (alsa/pulse) with WirePlumber, as on CachyOS.
# JACK apps: run them through the `pw-jack` wrapper (from pipewire.jack).
{ ... }:
{
  flake.modules.nixos.audio =
    { pkgs, ... }:
    {
      security.rtkit.enable = true;
      services.pulseaudio.enable = false;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
      };
      environment.systemPackages = with pkgs; [
        alsa-utils
        pavucontrol
        pipewire.jack # pw-jack wrapper
      ];
    };
}
