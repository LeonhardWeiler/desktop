{
  flake.modules.homeManager.legion =
    { lib, ... }:
    {
      home.file.".mixxx/soundconfig.xml".source = lib.mkForce ./mixxx/soundconfig.xml;
    };

  # Mixxx opens the controller's 4 channels through ALSA, which fails while PipeWire holds the card.
  flake.modules.nixos.legion.services.pipewire.wireplumber.extraConfig."51-ddj-flx4"."monitor.alsa.rules" =
    [
      {
        matches = [ { "device.name" = "~alsa_card.usb-.*DDJ-FLX4.*"; } ];
        actions.update-props."device.disabled" = true;
      }
    ];
}
