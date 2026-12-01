{
  flake.modules.nixos.android.nixpkgs.config.android_sdk.accept_license = true;

  flake.modules.homeManager.android =
    { pkgs, ... }:
    let
      sdk =
        (pkgs.androidenv.composeAndroidPackages {
          platformVersions = [ "36" ];
          includeEmulator = true;
          includeSystemImages = true;
          systemImageTypes = [ "google_apis" ];
          abiVersions = [ "x86_64" ];
        }).androidsdk;
    in
    {
      # T3 Code finds the SDK only at ~/Android/Sdk and wants cmdline-tools/latest.
      home.file."Android/Sdk".source = pkgs.runCommand "android-sdk-home" { } ''
        root=${sdk}/libexec/android-sdk
        mkdir -p $out/cmdline-tools
        for f in $root/*; do
          [ "$(basename $f)" = cmdline-tools ] || ln -s $f $out/
        done
        ln -s $root/cmdline-tools/* $out/cmdline-tools/latest
      '';
    };
}
