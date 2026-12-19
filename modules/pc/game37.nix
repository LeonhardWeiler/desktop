{ inputs, ... }:
{
  flake.modules.nixos.pc =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (inputs.game37.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
          nativeCheckInputs = (old.nativeCheckInputs or [ ]) ++ [ pkgs.fontconfig ];
          FONTCONFIG_FILE = pkgs.makeFontsConf { fontDirectories = [ pkgs.adwaita-fonts ]; };
        }))
      ];
    };
}
