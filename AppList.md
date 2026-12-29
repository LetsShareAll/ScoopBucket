# 应用列表

> [!TIP]
> 每个代码块右上角都有复制按钮，可按需分别复制下面的命令。

每个应用提供三条独立命令：添加 Bucket、Scoop 安装和全局安装。

## 应用索引

- [bettergi](#bettergi)
- [desktoptwin](#desktoptwin)
- [fluxdo](#fluxdo)
- [hghub](#hghub)
- [ja-netfilter](#ja-netfilter)
- [kazumi](#kazumi)
- [lx-music-desktop](#lx-music-desktop)
- [lx-music-desktop-beta](#lx-music-desktop-beta)
- [maapetit](#maapetit)
- [march7thassistant](#march7thassistant)
- [petitpad](#petitpad)
- [piliplus](#piliplus)
- [ptr](#ptr)
- [radeontuner](#radeontuner)

## bettergi

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [0.69.0](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/bettergi.json)
- **应用简介：** 更好的原神：基于计算机视觉技术的《原神》自动化辅助工具，支持自动拾取、自动剧情、自动钓鱼、自动伐木、自动刷本等功能。
- **项目主页：** <https://github.com/babalae/better-genshin-impact>
- **许可协议：** GPL-3.0-only
- **注意事项：**
  - BetterGI 为便携版应用：`User`（配置、脚本、键鼠录制、插件数据等）、`Plugins`（已安装插件及可选运行时）与 `log\screenshot`（手动截图）由 Scoop persist 保留。
  - `log` 下的运行日志与调试图片、`Data`（缓存、下载、临时文件、WebView2 数据）以及 `Repos`（可重新拉取的脚本仓库）不持久化，更新时会被清理。
  - 普通卸载不会删除上述由 Scoop persist 保留的数据；执行 `scoop uninstall bettergi --purge` 时会一并删除。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/bettergi
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/bettergi -g
       ```

## desktoptwin

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [0.6.1](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/desktoptwin.json)
- **应用简介：** 把 Windows 子会话变成桌面上的一扇窗口（桌面分身），让同一台电脑同时运行两套独立的桌面与全屏程序。
- **项目主页：** <https://github.com/batvbs/DesktopTwin>
- **许可协议：** GPL-3.0-only
- **注意事项：**
  - 必须以管理员权限运行。
  - DesktopTwin 不是便携版应用。
  - 设置、日志与流程数据存储于 `%APPDATA%\DesktopTwin`。
  - MCP 令牌存储于 `%LOCALAPPDATA%\DesktopTwin`，会话代理与修复数据存储于 `%PROGRAMDATA%\DesktopTwin`，临时数据位于 `%TEMP%\DesktopTwin`。
  - 普通卸载不会删除上述数据；执行 `scoop uninstall desktoptwin --purge` 时会一并删除，请注意备份！
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/desktoptwin
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/desktoptwin -g
       ```

## fluxdo

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [0.2.33](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/fluxdo.json)
- **应用简介：** 一个真诚、友善、团结、专业的 Linux.do 第三方客户端。
- **项目主页：** <https://github.com/Lingyan000/fluxdo>
- **许可协议：** GPL-3.0-only
- **注意事项：**
  - FluxDO 不是便携版应用。
  - 设置、窗口状态、插件、字体/OCR 模型、DOH 证书与 WebView2 数据等存储于 `%APPDATA%\com.example\FluxDO`。
  - Hive 数据库、日志、登录 Cookie、离线收藏正文与 AI 生成图片写入用户 `文档` 目录下的 `hive`、`logs`、`.cookies`、`bookmark_articles`、`ai_generated_images` 等子目录；下载文件默认保存到系统 `下载` 目录。
  - 普通卸载不会删除上述数据；执行 `scoop uninstall fluxdo --purge` 时仅自动清理 `%APPDATA%\com.example\FluxDO`，`文档` 目录中的数据不会被自动删除，请按需手动备份或清理。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/fluxdo
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/fluxdo -g
       ```

## hghub

- **更新时间（UTC-8）：** [2026-12-27](https://github.com/LetsShareAll/ScoopBucket/commit/fabb9f697b77de3a1506fb08c14adac9f683e68d)
- **版本信息：** [0.0.12](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/hghub.json)
- **应用简介：** 一个通过插件连接内容的通用视频播放器，支持 HLS 与普通视频、本地收藏、观看历史与续播进度。
- **项目主页：** <https://github.com/Minireel/HGhub>
- **许可协议：** PolyForm-Noncommercial-1.0.0
- **注意事项：**
  - 需要 Microsoft Edge WebView2 Runtime（Windows 11 通常已预装；缺失时可执行 `scoop install extras/webview2`）。
  - HGhub 不内置内容源，也不分发第三方插件；首次使用需在插件中心自行导入 JavaScript 插件。
  - HGhub 不是便携版应用：官方 `_portable.zip` 只是免安装压缩包，数据仍写入用户目录。
  - 插件、片库、设置、登录 Cookie、网络代理、窗口状态与调试日志等存储于 `%APPDATA%\com.hghub.player`（`hpp` 子目录、`debug.log` 等）。
  - 界面偏好等 WebView2 本地存储与缓存位于 `%LOCALAPPDATA%\com.hghub.player`。
  - 普通卸载不会删除上述数据；执行 `scoop uninstall hghub --purge` 时会一并删除，请注意备份！
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/hghub
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/hghub -g
       ```

## ja-netfilter

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [2025.3.0](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/ja-netfilter.json)
- **应用简介：** A Java agent framework for network filtering and license validation manipulation.
- **项目主页：** <https://gitee.com/ja-netfilter/ja-netfilter>
- **许可协议：** GPL-3.0
- **注意事项：**
  - ja-netfilter 需要已安装 Java（JDK）运行环境；建议以 `-javaagent:<路径>\ja-netfilter.jar=custom` 的方式作为 Java agent 加载，或执行 `ja-netfilter` 使用 `attach` 模式。
  - ja-netfilter 为便携版应用：仅通过 `custom` 尾缀使用的 `config-custom` 与 `plugins-custom` 目录由 Scoop persist 保留；默认的 `config`、`plugins` 不持久化，更新时会被清理。
  - 建议在 `config-custom` 与 `plugins-custom` 中添加或修改配置与插件；官方默认的 `config`、`plugins` 不会自动复制到这两个目录，请按需手动复制。
  - 普通卸载不会删除上述由 Scoop persist 保留的目录；执行 `scoop uninstall ja-netfilter --purge` 时会一并删除。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/ja-netfilter
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/ja-netfilter -g
       ```

## kazumi

- **更新时间（UTC-8）：** [2026-12-28](https://github.com/LetsShareAll/ScoopBucket/commit/a9eed833c0eff3ba8ddd76d7d81cb8555b077f71)
- **版本信息：** [2.5.2](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/kazumi.json)
- **应用简介：** 基于自定义规则的番剧采集APP，支持流媒体在线观看，支持弹幕，支持实时超分辨率。
- **项目主页：** <https://kazumi.app/>
- **许可协议：** GPL-3.0
- **注意事项：**
  - Kazumi 不是便携版应用。
  - 其设置文件存储于 `%APPDATA%\com.example\kazumi`，本地数据存储于 `%LOCALAPPDATA%\com.example\kazumi`。
  - 普通卸载不会删除上述数据；执行 `scoop uninstall kazumi --purge` 时会一并删除，请注意备份！
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/kazumi
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/kazumi -g
       ```

## lx-music-desktop

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [2.12.7](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/lx-music-desktop.json)
- **应用简介：** An electron-based music player.
- **项目主页：** <https://lyswhut.github.io/lx-music-doc>
- **许可协议：** Apache-2.0
- **注意事项：**
  - LX Music 为便携版应用：`portable` 目录由 Scoop persist 保留。
  - 普通卸载不会删除该目录；执行 `scoop uninstall lx-music-desktop --purge` 时会一并删除。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/lx-music-desktop
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/lx-music-desktop -g
       ```

## lx-music-desktop-beta

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [2.12.8-beta.1](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/lx-music-desktop-beta.json)
- **应用简介：** An electron-based music player - beta version.
- **项目主页：** <https://lyswhut.github.io/lx-music-doc>
- **许可协议：** Apache-2.0
- **注意事项：**
  - LX Music Beta 为便携版应用：`portable` 目录由 Scoop persist 保留。
  - 普通卸载不会删除该目录；执行 `scoop uninstall lx-music-desktop-beta --purge` 时会一并删除。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/lx-music-desktop-beta
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/lx-music-desktop-beta -g
       ```

## maapetit

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [0.3.0-beta.5](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/maapetit.json)
- **应用简介：** 《星布谷地》（Petit Planet）游戏自动化小助手，基于 MaaFramework 与图像识别，支持日常领奖、自动寻路、自动钓鱼等功能。
- **项目主页：** <https://github.com/architect9331/MaaPetit>
- **许可协议：** AGPL-3.0-only
- **注意事项：**
  - MaaPetit 为便携版应用：`config`（配置、账号与统计等）、`assets`（自定义背景）、`exports`（相册导出）与 `screenshots`（任务截图）由 Scoop persist 保留。
  - `cache`、`logs`、`debug`、`debug_exports` 等缓存、日志与调试导出不持久化，更新时会被清理。
  - 普通卸载不会删除上述由 Scoop persist 保留的数据；执行 `scoop uninstall maapetit --purge` 时会一并删除。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/maapetit
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/maapetit -g
       ```

## march7thassistant

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [2026.12.26](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/march7thassistant.json)
- **应用简介：** 《崩坏：星穹铁道》开源自动化助手：日常交给三月七，开拓留给你。
- **项目主页：** <https://github.com/moesnow/March7thAssistant>
- **许可协议：** GPL-3.0-only
- **注意事项：**
  - March7thAssistant 为便携版应用：`userdata` 下的 `config.yaml`（主配置）、`accounts`（账号）、`workflows`（任务流）、`gacha`（抽卡记录）、`exports`（角色导出）、`external`（外部工具配置）与 `screenshots`（手动截图）由 Scoop persist 保留。
  - `userdata` 下的 `logs`、`cache`、`temp`、`state`、`browser`、`backup` 以及配置备份等日志、缓存、登录状态和临时/备份数据不持久化，更新时会被清理。
  - 普通卸载不会删除上述由 Scoop persist 保留的数据；执行 `scoop uninstall march7thassistant --purge` 时会一并删除。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/march7thassistant
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/march7thassistant -g
       ```

## petitpad

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [2.0.10](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/petitpad.json)
- **应用简介：** 《星布谷地》（Petit Planet）多协议原生手柄适配工作台，支持 USB/蓝牙直连 DualSense、Xbox/国产手柄与 Switch Pro。
- **项目主页：** <https://github.com/chixialiangkong/Petit_Planet_DualSense_Controller>
- **许可协议：** Proprietary
- **注意事项：**
  - PetitPad 不是便携版应用。
  - 其配置、键位与反馈数据存储于 `%LOCALAPPDATA%\PetitPad`。
  - 普通卸载不会删除上述数据；执行 `scoop uninstall petitpad --purge` 时会一并删除，请注意备份！
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/petitpad
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/petitpad -g
       ```

## piliplus

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [1.1.6](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/piliplus.json)
- **应用简介：** 使用 Flutter 开发的 BiliBili 第三方客户端。
- **项目主页：** <https://github.com/bggRGjQaUbCoE/PiliPlus>
- **许可协议：** GPL-3.0
- **注意事项：**
  - PiliPlus 不是便携版应用。
  - 其设置文件存储于 `%APPDATA%\com.example\piliplus`，本地数据存储于 `%LOCALAPPDATA%\com.example\piliplus`。
  - 普通卸载不会删除上述数据；执行 `scoop uninstall piliplus --purge` 时会一并删除，请注意备份！
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/piliplus
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/piliplus -g
       ```

## ptr

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [0.15.2](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/ptr.json)
- **应用简介：** The missing PowerToys Run plugin manager.
- **项目主页：** <https://github.com/8LWXpg/ptr>
- **许可协议：** MIT
- **注意事项：**
  - ptr 需要已安装 PowerToys（含 PowerToys Run）。
  - ptr 不是便携版应用：配置文件 `version.toml` 位于 `%LOCALAPPDATA%\Microsoft\PowerToys\PowerToys Run\Plugins`，其管理的 PowerToys Run 插件也位于该目录。
  - 普通卸载以及执行 `scoop uninstall ptr --purge` 都不会清理该目录中的配置与插件；如需移除请手动处理。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/ptr
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/ptr -g
       ```

## radeontuner

- **更新时间（UTC-8）：** [2026-12-26](https://github.com/LetsShareAll/ScoopBucket/commit/5fed13ecf0095f0baa01f4c268a9f0ac47421bc5)
- **版本信息：** [0.76.0.0](https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket/radeontuner.json)
- **应用简介：** An easy-to-use alternative to the AMD Adrenalin Software for users who want the basics and use the driver-only install type.
- **项目主页：** <https://github.com/dumbie/RadeonTuner>
- **许可协议：** Proprietary
- **注意事项：**
  - 需要 AMD Radeon 驱动 25.5.1 或更高版本（仅安装驱动），以及 RDNA 或更新架构的显卡。
  - RadeonTuner 为便携版应用：`Settings\Settings.json`（应用设置）与 `Profiles`（调校配置）由 Scoop persist 保留；若程序目录不可写，则回退到 `%LOCALAPPDATA%\RadeonTuner`。
  - 随附的 `Settings\Updater.json`、`Debug.log`（`-debug` 时生成）等程序自带配置与调试日志不持久化，更新时会被清理。
  - 普通卸载不会删除上述由 Scoop persist 保留的数据；执行 `scoop uninstall radeontuner --purge` 时会一并删除。若实际使用 `%LOCALAPPDATA%\RadeonTuner` 回退目录，该目录不会被自动清理，请手动处理。
- **安装命令：**

  1. 添加 Bucket：

     ```powershell
     scoop bucket add lssa https://github.com/LetsShareAll/ScoopBucket.git
     ```

  2. 安装软件（二选一）：

     - 用户安装：

       ```powershell
       scoop install lssa/radeontuner
       ```

     - 全局安装：

       ```powershell
       sudo scoop install lssa/radeontuner -g
       ```
