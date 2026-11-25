{
  autoPatchelfHook,
  fetchurl,
  fontconfig,
  freetype,
  harfbuzz,
  lib,
  libdrm,
  libglvnd,
  libxcb,
  makeWrapper,
  stdenvNoCC,
  unzip,
  wayland,
  xcb-util-cursor,
  xdg-utils,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "activitywatch-bin";
  version = "0.14.3";

  src = fetchurl {
    url = "https://github.com/ActivityWatch/activitywatch/releases/download/v${finalAttrs.version}/activitywatch-v${finalAttrs.version}-linux-x86_64.zip";
    hash = "sha256-u+ZgSqPbSxivVGs+xfVzFNGT+k7MPwVAQ1HwXW3Sw1E=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
    unzip
  ];

  buildInputs = [
    fontconfig
    freetype
    harfbuzz
    libdrm
    libglvnd
    libxcb
    wayland
    xcb-util-cursor
  ];

  sourceRoot = "activitywatch";
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    appDir="$out/libexec/activitywatch"
    mkdir -p "$appDir" "$out/bin" "$out/share/applications" "$out/share/icons/hicolor"
    cp -a . "$appDir"

    makeWrapper "$appDir/aw-qt" "$out/bin/aw-qt" \
      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}

    for program in \
      aw-notify/aw-notify \
      aw-server/aw-server \
      aw-server-rust/aw-server-rust \
      aw-server-rust/aw-sync \
      aw-watcher-afk/aw-watcher-afk \
      aw-watcher-input/aw-watcher-input \
      aw-watcher-window/aw-watcher-window
    do
      makeWrapper "$appDir/$program" "$out/bin/$(basename "$program")"
    done

    install -Dm644 aw-qt.desktop "$out/share/applications/activitywatch.desktop"
    install -Dm644 media/logo/logo.svg \
      "$out/share/icons/hicolor/scalable/apps/activitywatch.svg"
    install -Dm644 media/logo/logo.png \
      "$out/share/icons/hicolor/512x512/apps/activitywatch.png"
    install -Dm644 media/logo/logo-128.png \
      "$out/share/icons/hicolor/128x128/apps/activitywatch.png"

    runHook postInstall
  '';

  preFixup = ''
    while IFS= read -r directory; do
      addAutoPatchelfSearchPath "$directory"
    done < <(find "$out/libexec/activitywatch" -type d)
  '';

  meta = {
    description = "Automated time tracker with a focus on privacy";
    homepage = "https://activitywatch.net/";
    downloadPage = "https://github.com/ActivityWatch/activitywatch/releases";
    changelog = "https://github.com/ActivityWatch/activitywatch/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mpl20;
    mainProgram = "aw-qt";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
})
