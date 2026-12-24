# scoop-keiyou

`scoop-keiyou` 是我个人维护的 [Scoop](https://scoop.sh/) 软件源（bucket），收录常用的 Windows 软件安装清单。后续会陆续添加更多软件。

## 添加软件源

安装 Scoop 和 Git 后，在 PowerShell 中添加软件源。此操作只需执行一次。

```powershell
scoop bucket add keiyou https://github.com/kagenokeiyou/scoop-keiyou
```

## 软件列表

<!-- apps:start -->
| 软件 | 包名 | 版本 | 功能 | 架构 |
| --- | --- | --- | --- | --- |
| [Remote Control](https://github.com/Peteroooooooo/remote-control) | [`remote-control`](bucket/remote-control.json) | 1.3.7-rc.1 | 免账号的远程桌面、终端和文件传输 | x64 |
| [VeneraNext](https://github.com/CyrilPeng/Venera-Next) | [`venera-next`](bucket/venera-next.json) | 1.21.0 | 支持本地漫画、WebDAV 和第三方网络漫画源的漫画阅读器 | x64 |
<!-- apps:end -->

点击软件名可访问上游项目，点击包名可查看对应的安装清单。

## 管理软件

将 `<包名>` 替换为上表中的包名。例如，安装 Remote Control 时运行 `scoop install keiyou/remote-control`。

| 操作 | 命令 |
| --- | --- |
| 从本源安装软件 | `scoop install keiyou/<包名>` |
| 刷新 Scoop 和所有已添加的软件源 | `scoop update` |
| 更新指定软件 | `scoop update <包名>` |
| 卸载指定软件 | `scoop uninstall <包名>` |
| 移除本软件源 | `scoop bucket rm keiyou` |

## 软件使用说明

### Remote Control

- 从开始菜单打开 **Remote Control**，或运行 `remote-control`。安装时不会启动程序或启用后台服务。
- 上游建议同时更新各端和自建中转服务，以免版本不兼容。
- 如果启用过后台服务，请先在应用设置中卸载该服务，再卸载软件。

## 维护软件源

[GitHub Actions](https://github.com/kagenokeiyou/scoop-keiyou/actions/workflows/update.yml) 每天 UTC 00:23（北京时间 08:23）检查一次上游版本，也可手动运行。发现新版时，Scoop 会更新下载地址和哈希值。推送清单到 `main` 时也会重新生成软件列表。

使用 GitHub Releases 的软件跟随上游 Latest 发布。是否跳过预发布版本以 GitHub 的 `prerelease` 标记为准。即使版本号包含 RC 或 Beta，只要上游将其标为非预发布并设为 Latest，软件源也会更新。

添加软件时，在 `bucket/` 下创建 JSON 清单并配置 `checkver` 和 `autoupdate`。表格使用第一个开始菜单快捷方式的名称，没有快捷方式时使用包名。在本地运行 `pwsh -File bin/update-readme.ps1` 可预览列表。
