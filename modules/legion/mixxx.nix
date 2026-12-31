{
  flake.modules.homeManager.legion =
    { lib, ... }:
    {
      home.file.".mixxx/soundconfig.xml".source = lib.mkForce ./mixxx/soundconfig.xml;
    };

  # Channels 1-2 are the speakers, 3-4 the headphones; Mixxx addresses them as front and rear.
  flake.modules.nixos.legion.services.pipewire.wireplumber.extraConfig."51-ddj-flx4"."monitor.alsa.rules" =
    [
      {
        matches = [ { "device.name" = "~alsa_card.usb-.*DDJ-FLX4.*"; } ];
        actions.update-props."device.profile" = "pro-audio";
      }
      {
        matches = [ { "node.name" = "~alsa_output.usb-.*DDJ-FLX4.*"; } ];
        actions.update-props = {
          "audio.position" = "FL,FR,RL,RR";
          "priority.session" = 2000;
        };
      }
      {
        matches = [ { "node.name" = "~alsa_input.usb-.*DDJ-FLX4.*"; } ];
        actions.update-props."priority.session" = 100;
      }
    ];
}
