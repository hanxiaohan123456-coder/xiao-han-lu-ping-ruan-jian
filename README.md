# 晓寒录屏软件（韩晓寒录屏软件）

Windows 桌面录屏工具。本仓库用于存放软件安装包与相关脚本。

## 下载与安装

1. 进入本仓库的 [Releases](../../releases) 页面，下载最新版本的 `HanXiaohanRecorder.exe`（即「韩晓寒录屏软件」，约 199 MB）。
2. 双击 `HanXiaohanRecorder.exe` 即可运行；如需安装到本机，按程序提示操作。

> **为什么安装包在 Releases 里？**
> 安装包大小为 208,821,221 字节（约 199 MiB），超过 GitHub 仓库单文件 100 MB 的限制，因此以 Release 附件形式提供下载，不直接提交到 Git 仓库中。

## 卸载

仓库中的 `uninstall.ps1` 是随软件生成的卸载脚本。在 PowerShell 中运行可删除桌面/开始菜单快捷方式、安装目录 `%LOCALAPPDATA%\Programs\HanXiaohanRecorder` 及注册表卸载项；配置与日志默认保留在 `%APPDATA%\HanXiaohanRecorder`，需手动清理。

## 文件说明

| 文件 | 位置 | 说明 |
| --- | --- | --- |
| `HanXiaohanRecorder.exe` | Releases 附件 | Windows 可执行程序（韩晓寒录屏软件） |
| `uninstall.ps1` | 仓库根目录 | 卸载脚本 |
| `README.md` | 仓库根目录 | 本说明文档 |
