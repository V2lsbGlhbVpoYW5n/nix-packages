# ActivityWatch 官方二进制包

使用 [ActivityWatch 正式发布](https://github.com/ActivityWatch/activitywatch/releases)的 Linux x86_64 classic ZIP。Rust 后端、Web UI、同步工具和 Qt 托盘来自同一发布包。Wayland 窗口与空闲采集可搭配 Nixpkgs 的 `awatcher`。

在仓库根目录执行 `nix build .#activitywatch-bin`。使用方加载本仓库的 `overlays.default` 后，可通过 `pkgs.activitywatch-bin` 引用此包。`bin/aw-server-rust` 启动 Rust 后端。

升级时修改 `package.nix` 的版本和官方 ZIP 的 SHA256，构建并验证后端与 Web UI，再更新使用方的 flake lock。
