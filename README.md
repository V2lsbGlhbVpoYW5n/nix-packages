# nix-packages

Personal Nix packages and an overlay for packages not yet available in
nixpkgs, following the `pkgs/by-name` layout.

## Usage

Build a package from this repository:

```sh
nix build .#arima
```

Use the overlay from another flake:

```nix
nixpkgs.overlays = [ inputs.nix-packages.overlays.default ];
```

Package expressions are licensed under the repository license. Packaged
software retains its upstream license.

## OpenKnowledge

`nix build .#open-knowledge` builds the CLI, web editor and HTTP MCP server.
See [package notes](pkgs/by-name/op/open-knowledge/README.md) for upstream,
version pinning, the dependency security override and update steps.

## Oh My Pi

`nix build .#omp-bin` installs the [Oh My Pi release binary](https://github.com/can1357/oh-my-pi/releases)
for x86-64 Linux hosts with the standard glibc loader, such as Astoria.
Update the version and SHA-256 together in `pkgs/by-name/om/omp-bin/package.nix`.

## niri-screenshare

Build the [niri ScreenCast backend](https://github.com/pantarune/niri-screenshare) with its GTK picker deferred to the portal Start request for Tencent Meeting compatibility.

## Clash Nyanpasu

`nix build .#clash-nyanpasu` wraps the [official Clash Nyanpasu AppImage](https://github.com/libnyanpasu/clash-nyanpasu/releases)
for x86-64 Linux and installs its desktop entry and icons.
