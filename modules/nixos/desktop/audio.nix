{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.ice.desktop.enable {
    services.pulseaudio.enable = false;

    # Lets PipeWire get realtime priority (fewer audio crackles)
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
}
