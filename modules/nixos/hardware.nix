{
  hardware = {
    graphics.enable = true;
    enableRedistributableFirmware = true;
    bluetooth.enable = true;
  };

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true; # звук в 32-битных играх и Wine через ALSA
    pulse.enable = true;
    # jack.enable убран (deprecated): для JACK-приложений используйте pw-jack
  };
}
