# scoop-keiyou

`scoop-keiyou` 是我个人维护的 [Scoop](https://scoop.sh/) 软件源（bucket），收录常用的 Windows 软件安装清单。后续会陆续添加更多软件。

## 添加软件源

安装 Scoop 和 Git 后，在 PowerShell 中添加软件源。此操作只需执行一次。

```powershell
scoop bucket add keiyou https://github.com/kagenokeiyou/scoop-keiyou
```

## 软件列表

| 软件 | 包名 | 功能 | 架构 |
| --- | --- | --- | --- |
| [Remote Control](https://github.com/Peteroooooooo/remote-control) | [`remote-control`](bucket/remote-control.json) | 远程桌面、终端和文件传输 | x64 |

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
