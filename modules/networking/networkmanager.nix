# NetworkManager + systemd-resolved + VPN plugins. Declarative profiles live in nm-profiles.nix (sops).
{ ... }:
{
  flake.modules.nixos.networkmanager =
    { config, pkgs, ... }:
    {
      networking.hostName = config.hostSpec.name;
      networking.networkmanager = {
        enable = true;
        dns = "systemd-resolved";
        wifi.backend = "wpa_supplicant";
        plugins = (import ../../packages.nix pkgs).extra.networkmanager-plugins;
      };

      services.resolved.enable = true;
      networking.modemmanager.enable = true;
      hardware.usb-modeswitch.enable = true;

      environment.systemPackages = (import ../../packages.nix pkgs).system.networkmanager;
    };
}
