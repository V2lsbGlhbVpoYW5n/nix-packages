# Zotero CLI / MCP server

Upstream: https://github.com/54yyyu/zotero-mcp (PyPI `zotero-mcp-server`).
Version: 0.17.5. Provides `zotero-cli`, `zotero-mcp` and `zotero-mcp-server`.

The package builds from fixed PyPI sources, including the Rust
`pdf-inspector` 0.2.6 dependency. PyMuPDF and EbookLib provide the upstream
PDF extra. Semantic search dependencies (ChromaDB and model runtimes) are
not enabled. `pyzotero` is pinned to 1.14.0 for the required local-write API
while retaining the httpx dependency available in the consuming Nixpkgs.
The package uses a local Python scope with `mcp = mcp_1` when available:
FastMCP 3 requires MCP SDK 1.x, while newer Nixpkgs defaults to SDK 2.x
and marks that incompatible combination broken. Other Python applications
keep the default SDK. Remove this override when FastMCP supports SDK 2.

Build from this repository with `nix build .#zotero-mcp-server`.
Astoria installs this package from the nix-packages overlay and manages
local-mode configuration in Home Manager. The Codex skill is
installed separately and is not managed by this package.

To update, refresh the changed source versions and hashes in `package.nix`,
including the Cargo dependency hash when updating pdf-inspector. Build and
check both CLI entry points and PDF imports, then refresh Astoria's
`nix-packages` flake input and switch Home Manager.
