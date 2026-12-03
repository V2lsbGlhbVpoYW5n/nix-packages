{
  lib,
  python3Packages,
  fetchPypi,
  rustPlatform,
}:
let
  # FastMCP 3 still requires MCP SDK 1.x. Keep this override local to Zotero.
  pythonPackages = python3Packages.overrideScope (
    _: prev: {
      mcp = prev.mcp_1 or prev.mcp;
    }
  );
  pdf-inspector = pythonPackages.buildPythonPackage rec {
    pname = "pdf-inspector";
    version = "0.2.6";
    pyproject = true;
    src = fetchPypi {
      inherit version;
      pname = "pdf_inspector";
      hash = "sha256-W7OH85v3qTsCtJGItnC5eY+MzH5Y9o7uWIOlEqoFzrI=";
    };
    cargoDeps = rustPlatform.fetchCargoVendor {
      inherit src;
      hash = "sha256-/PTqpmL2JdnK/Ejo3IAK/DqTSVrA9zTmFnmRPoc4tLc=";
    };
    nativeBuildInputs = [
      rustPlatform.cargoSetupHook
      rustPlatform.maturinBuildHook
    ];
    buildFeatures = [ "python" ];
    pythonImportsCheck = [ "pdf_inspector" ];
    meta = {
      homepage = "https://github.com/firecrawl/pdf-inspector";
      license = lib.licenses.mit;
    };
  };
  # 1.14 adds the local-write API required by zotero-mcp-server. Keep httpx
  # compatibility with this Nixpkgs; 1.15+ switches to the separate httpx2.
  pyzotero = pythonPackages.pyzotero.overridePythonAttrs (_: rec {
    version = "1.14.0";
    src = fetchPypi {
      pname = "pyzotero";
      inherit version;
      hash = "sha256-fNszx6WSuGUCZg7R71GIavcqI/XUZ7cRKUUiBE9B14s=";
    };
    # Use the Nixpkgs build backend; the upper bound is packaging-only.
    postPatch = ''
      substituteInPlace pyproject.toml \
        --replace-fail "uv_build>=0.8.14,<0.12.0" "uv-build"
    '';
  });
in
pythonPackages.buildPythonApplication rec {
  pname = "zotero-mcp-server";
  version = "0.17.5";
  pyproject = true;
  src = fetchPypi {
    pname = "zotero_mcp_server";
    inherit version;
    hash = "sha256-Yn+pOkb2gIdfHVlYij5zPy2nbj8DJQklBNeryTbYcmY=";
  };
  build-system = [ pythonPackages.hatchling ];
  dependencies =
    with pythonPackages;
    [
      bibtexparser
      fastmcp
      httpx
      markdown-it-py
      markdownify
      pydantic
      python-dotenv
      requests
      unidecode
      pymupdf
      ebooklib
    ]
    ++ [
      pdf-inspector
      pyzotero
    ];
  pythonImportsCheck = [
    "zotero_mcp.cli_standalone"
    "zotero_mcp.cli"
  ];
  meta = {
    description = "Zotero CLI and MCP server with local PDF support";
    homepage = "https://github.com/54yyyu/zotero-mcp";
    license = with lib.licenses; [
      mit
      agpl3Plus
    ];
    mainProgram = "zotero-cli";
  };
}
