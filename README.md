# scoop-keiyou

这个 [Scoop](https://scoop.sh/) 软件源提供 [Remote Control](https://github.com/Peteroooooooo/remote-control) 的 Windows x64 桌面版，支持远程桌面、终端和文件传输。

## 安装

在 PowerShell 中运行以下命令。首次添加软件源需要 Git。

```powershell
scoop bucket add keiyou https://github.com/kagenokeiyou/scoop-keiyou
scoop install keiyou/remote-control
```

在开始菜单中打开 **Remote Control**，或运行 `remote-control`。Scoop 从上游 GitHub Releases 下载单文件程序并校验 SHA-256。安装时不会启动程序或启用后台服务。

## 更新

```powershell
scoop update
scoop update remote-control
```

上游建议同时更新各端和自建中转服务，以免版本不兼容。

## 卸载

如果你曾在应用内启用后台服务，请先在设置中卸载该服务。

```powershell
scoop uninstall remote-control
```

如需移除软件源，运行 `scoop bucket rm keiyou`。
