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
