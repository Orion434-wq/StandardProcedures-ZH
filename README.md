# Standard Procedures 简体中文汉化补丁

Steam 游戏 **Standard Procedures**（AppID 3585490）的简体中文汉化补丁，当前适配游戏 **1.0.9** 版本。

游戏界面、菜单、物品描述、提示、新闻字幕等英文文本已替换为简体中文。

## 下载

到本仓库的 **Releases** 页面下载最新版压缩包（`Standard_Procedures_CN_Patch_v1.0.9.zip`，约 168 MB）。
仓库正文里只放脚本和说明，不含游戏资源。

> 历史版本：游戏 1.0.6 用 Release **v1.0**，1.0.7 用 **v1.1**，1.0.8 用 **v1.2**；当前 1.0.9 请使用 **v1.3**（1.0.9 补丁）。

## 安装

1. 关闭游戏，确认任务管理器里没有 `Standard_Procedures.exe`。
2. 解压下载的压缩包。
3. 双击 `一键汉化.bat`：
   - 脚本默认使用游戏目录 `D:\SteamLibrary\steamapps\common\Standard Procedures`；
   - 首次运行时会把原版 `Standard_Procedures.pck` 备份为同目录的 `Standard_Procedures.pck.orig`；
   - 然后把汉化后的 `Standard_Procedures.pck` 写入游戏目录。
4. 从 Steam 正常启动游戏，文本即为中文。

> 游戏装在别处时：用记事本打开 `一键汉化.bat`，修改 `GAME_DIR=` 那一行；
> 或者把解压出来的全部文件放进游戏目录，再双击 bat（脚本会自动改用 bat 所在目录）。

## 还原

双击 `一键还原.bat`，脚本会把 `Standard_Procedures.pck.orig` 复制回 `Standard_Procedures.pck`，恢复英文原版。

> 在 Steam 里执行「验证游戏文件完整性」也会把资源包重置为官方英文版；
> 之后重新运行 `一键汉化.bat` 即可恢复汉化。

## 汉化范围

| 项目 | 数量 |
|---|---|
| 译文条目 | 1578 |
| 修改的资源文件 | 888（`.res` 629 / `.scn` 195 / `.gdc` 64） |
| 替换的文本槽位 | 1986 |
| 未改动文件 | 10523（与原版字节级一致） |

汉化只替换资源包内的文本，不改 exe、不改存档、不联网、不收集任何数据。
PCK 内全部条目 MD5 校验通过，11411 个条目的路径与顺序不变。

### 校验值

| 文件 | MD5 | SHA256 |
|---|---|---|
| 原版 `Standard_Procedures.pck`（1.0.9） | `f34fb496b9a4a0d27db956ae56f82f8b` | `b256999261cec8fd315f867d3aac7a3a93fd65f6c74556e9a167dc114d9fb26d` |
| 汉化版 `Standard_Procedures.cn.pck` | `23d63662f3831d61097cb48cf60359dd` | `fe8736b79ae65733427f3f966add6587f5aed88b33a781dc8433fec619d0c87e` |
| 发布包 `Standard_Procedures_CN_Patch_v1.0.9.zip` | `8d325dced37bffc0ba1561d4c60616cf` | `f835d445737040ec139e03896962b056993de27e4d572fedad6731a855bfe6ea` |

## 更新日志

### v1.3（适配游戏 1.0.9）
- 基于 1.0.9 资源包重新构建：1.0.9 更新了 8 个文件（大厅列表 `lobby_listing` 场景与脚本、大厅列表数据、VIP 模式、联机网络、`humanbone`、`project.binary` 版本号等）。
- 1.0.9 没有新增用户可见文本，沿用 1578 条译文；新增的 `redeploy num: ` 仅为调试打印，仍保留英文。
- 共 1578 条译文，888 个资源文件、1986 处文本槽位。

### v1.2（适配游戏 1.0.8）
- 基于 1.0.8 资源包重新构建：1.0.8 更新了 37 个文件（35 个 `.gdc` 脚本、`project.binary` 等），联机与反作弊相关提示有新增文本。
- 新增 4 条译文：自动封禁提示（`%s was auto-banned...`）、踢出成员提示（`Kicked member trying to call method...`）、修改游戏文件警告、陌生人联机提示（带换行版本）。
- 共 1578 条译文，888 个资源文件、1986 处文本槽位。

### v1.1（适配游戏 1.0.7）
- 基于 1.0.7 资源包重新构建：新增 Saiga / RPK-74 武器与弹匣、新设置项（Invert X / Invert Y、Megaphone Feedback / Radio Feedback）、断线提示等 14 条新文本翻译。
- 1.0.7 改写的 2 段文本（Kit Defender 描述、训练门人质说明）同步更新译文。
- 共 1575 条译文，887 个资源文件、1978 处文本槽位。

### v1.0（适配游戏 1.0.6）
- 首个版本：1563 条译文，883 个资源文件。

## 已知问题

- 中文字形依赖 Godot 的字体系统回退（`allow_system_fallback`）；若出现方块字，请反馈系统版本与字体情况。
- `SETTINGS`、`KILLER`、`LMB` 等 55 个 `.gdc` 内全大写短词保持英文：它们在脚本中可能作为逻辑键（职业、档案类型等）参与比较，替换会破坏玩法或存档，所以未翻译。
- 个别界面可能出现文本溢出或截断，欢迎带截图反馈位置。
- 游戏更新后补丁可能失效，需要重新适配。

## 兼容性

- 游戏版本：1.0.9（Godot 4.8 导出，Steam AppID 3585490）
- 系统：Windows

## 声明

- 游戏本体及全部资源版权归原作者 / 发行商所有，请支持正版。
- 本仓库的汉化文本与脚本仅供学习交流，请勿用于商业用途。
- 如权利人认为内容侵犯其权益，请联系删除。

## 仓库结构

```
README.md              本说明
使用说明.txt            随补丁分发的说明
scripts/一键汉化.bat     安装脚本
scripts/一键还原.bat     还原脚本
```

补丁本体（约 306 MB 的 `.pck`）超过 GitHub 仓库单文件 100 MB 的限制，因此放在 Releases 附件中提供。
