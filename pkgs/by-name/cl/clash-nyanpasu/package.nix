{
  lib,
  appimageTools,
  fetchurl,
  nix-update-script,
}:
let
  pname = "clash-nyanpasu";
  version = "2.0.1";
  src = fetchurl {
    url = "https://github.com/libnyanpasu/clash-nyanpasu/releases/download/v${version}/Clash.Nyanpasu_${version}_amd64.AppImage";
    hash = "sha256-IO4pFnXQaeMYukTF2NgHwxK1x+tQzJFzoSQ0/DdsZfc=";
  };
  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 "${appimageContents}/Clash Nyanpasu.desktop" \
      "$out/share/applications/clash-nyanpasu.desktop"
    cp -r "${appimageContents}/usr/share/icons" "$out/share"
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Clash GUI based on Tauri";
    homepage = "https://github.com/libnyanpasu/clash-nyanpasu";
    license = lib.licenses.gpl3Plus;
    mainProgram = "clash-nyanpasu";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
