# Fan and pump control: CoolerControl (GUI + root daemon).
{ ... }:
{
  flake.modules.nixos.cooling = {
    # Installs coolercontrol and starts coolercontrold.
    programs.coolercontrol.enable = true;
  };
}
