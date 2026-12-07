# Physical hardware support. Off by default: turn on per host, on real
# machines (a VM does not need any of it).
{
  config,
  lib,
  ...
}: let
  cfg = config.ice.hardware;
in {
  options.ice.hardware = {
    bluetooth.enable = lib.mkEnableOption "Bluetooth";
    printing.enable = lib.mkEnableOption "printing and network printer discovery";
    firmware.enable = lib.mkEnableOption "non-free firmware and firmware updates (fwupd)";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.bluetooth.enable {
      hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
    })

    (lib.mkIf cfg.printing.enable {
      services.printing.enable = true;
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
    })

    (lib.mkIf cfg.firmware.enable {
      hardware.enableRedistributableFirmware = true;
      # `fwupdmgr refresh && fwupdmgr update`
      services.fwupd.enable = true;
    })
  ];
}
