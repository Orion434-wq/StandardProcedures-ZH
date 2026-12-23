# Standard Procedures 简体中文汉化补丁

Steam 游戏 **Standard Procedures**（AppID 3585490）的简体中文汉化补丁。

游戏界面、菜单、物品描述、提示、新闻字幕等英文文本已替换为简体中文。

## 下载

到本仓库的 **Releases** 页面下载最新版压缩包（`Standard_Procedures_CN_Patch_v1.0.zip`，约 165 MB）。
仓库正文里只放脚本和说明，不含游戏资源。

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
| 译文条目 | 1563 |
| 修改的资源文件 | 883（`.res` 629 / `.scn` 191 / `.gdc` 63） |
| 替换的文本槽位 | 1966 |
| 未改动文件 | 10474（与原版字节级一致） |

汉化只替换资源包内的文本，不改 exe、不改存档、不联网、不收集任何数据。
PCK 内全部条目 MD5 校验通过，11357 个条目的路径与顺序不变。

### 校验值

| 文件 | MD5 | SHA256 |
|---|---|---|
| 原版 `Standard_Procedures.pck` | `5ee4659253f835655db0eb5a4aeed207` | `d53af1f44750ff00cbd704115952dd8deb0a3feafad597d9c4fb5069c3893d09` |
| 汉化版 `Standard_Procedures.cn.pck` | `c47fbfe3edae3247bed1bfdd97894f71` | `6f33f032b55df3658ae80c35215b7ddd31ff15c5ed3e845d047281589a19d1c1` |
| 发布包 `Standard_Procedures_CN_Patch_v1.0.zip` | `7e15859c669e26188e8a2d18c67b95ee` | `e01f14dea728c467c30669d6ecfa5fc331a2d9983fdca21c57543b9af09fa91c` |

## 已知问题

- 中文字形依赖 Godot 的字体系统回退（`allow_system_fallback`）；若出现方块字，请反馈系统版本与字体情况。
- `SETTINGS`、`KILLER`、`LMB` 等 55 个 `.gdc` 内全大写短词保持英文：它们在脚本中可能作为逻辑键（职业、档案类型等）参与比较，替换会破坏玩法或存档，所以未翻译。
- 个别界面可能出现文本溢出或截断，欢迎带截图反馈位置。
- 游戏更新后补丁可能失效，需要重新适配。

## 兼容性

- 游戏版本：1.0.6（Godot 4.8 导出，Steam AppID 3585490）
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

补丁本体（约 304 MB 的 `.pck`）超过 GitHub 仓库单文件 100 MB 的限制，因此放在 Releases 附件中提供。
