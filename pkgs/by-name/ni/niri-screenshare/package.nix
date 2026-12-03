{ callPackage }:

let
  upstream = builtins.fetchTarball {
    url = "https://codeload.github.com/pantarune/niri-screenshare/tar.gz/2b78dff8904adb642fcc916a7945a4ab684fd1ff";
    sha256 = "sha256-6kkAf365mYCgiAwVAhQWUHA4uUpFCg/FDfjTZNXJPgY=";
  };
in
(callPackage (upstream + "/nix/package.nix") { }).overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ [ ./picker-at-start.patch ];
})
