{
  lib,
  buildNpmPackage,
  fetchurl,
  nodejs_24,
}:

buildNpmPackage (finalAttrs: {
  pname = "gotgenes-pi-permission-system";
  version = "46.1.1";

  src = fetchurl {
    url = "https://registry.npmjs.org/@gotgenes/pi-permission-system/-/pi-permission-system-${finalAttrs.version}.tgz";
    hash = "sha256-NZOf97I2T2Ynoi7tEcZrLLyVIR7Z5alLr0JZUcdeEZI=";
  };

  nodejs = nodejs_24;
  npmDepsHash = "sha256-q2vdfUCzWLM4Gp20os+/GmDOtLEla+f0fwvyo9u9E/w=";
  # The Pi host supplies the peer dependencies and loads the extension source.
  npmFlags = [
    "--ignore-scripts"
    "--legacy-peer-deps"
    "--omit=dev"
  ];
  dontNpmBuild = true;

  postPatch = ''
    ${lib.getExe nodejs_24} -e 'const fs = require("node:fs"); const p = require("./package.json"); delete p.devDependencies; fs.writeFileSync("package.json", JSON.stringify(p, null, 2) + "\n");'
    cp ${./package-lock.json} package-lock.json
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    cp -r package.json src config schemas dist docs README.md CHANGELOG.md LICENSE node_modules "$out/"

    runHook postInstall
  '';

  meta = {
    description = "Permission enforcement extension for the Pi coding agent";
    homepage = "https://github.com/gotgenes/pi-packages/tree/main/packages/pi-permission-system";
    downloadPage = "https://github.com/gotgenes/pi-packages/releases";
    changelog = "https://github.com/gotgenes/pi-packages/blob/pi-permission-system-v${finalAttrs.version}/packages/pi-permission-system/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ prince213 ];
  };
})
