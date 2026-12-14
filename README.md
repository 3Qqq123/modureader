<p align="center">
  <img src="assets/icon/modu-app-icon.png" width="96" alt="Modu app icon">
</p>
<h1 align="center">默读 · Modu Reader</h1>
<p align="center">
  <a href="README.md">简体中文</a> · <a href="README_EN.md">English</a>
</p>

<p align="center">个人精简版阅读器。整理书库，专注本地阅读。</p>

<p align="center">
  <a href="https://github.com/sobranie2406/modureader/releases/latest"><img src="https://img.shields.io/github/v/release/sobranie2406/modureader?style=flat-square&amp;color=356858" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-536878?style=flat-square" alt="GPL-3.0-or-later"></a>
  <a href="#downloads"><img src="https://img.shields.io/badge/platforms-Android%20%C2%B7%20iOS%20%C2%B7%20macOS%20%C2%B7%20Windows%20%C2%B7%20Linux%20%C2%B7%20HarmonyOS-6d756c?style=flat-square" alt="Android, iOS, macOS, Windows, Linux and HarmonyOS"></a>
</p>
<p align="center">
  <a href="https://github.com/sobranie2406/modureader/releases/latest"><b>下载最新版</b></a> ·
  <a href="https://gitee.com/sobranie2406/modureader/releases">Gitee 镜像</a> ·
  <a href="#features">功能一览</a> ·
  <a href="docs/SETTINGS_zh.md">设置指南</a> ·
  <a href="docs/README.md">文档目录</a> ·
  <a href="https://t.me/Modureader">Telegram 频道</a> ·
  <a href="https://t.me/ModuReaderDiscussion">Telegram 讨论群</a> ·
  <a href="https://github.com/sobranie2406/modureader/issues">问题反馈</a>
</p>

本分支以 **HarmonyOS 7** 为个人使用目标。已精简 AI、知识库、翻译、词典、听书、高亮笔记、阅读统计与微信读书关联。尚未完成本分支的 HAP 编译与真机验证；下面的下载链接指向上游发行版。

![iPhone 与 Mac 单栏阅读及带进度条的阅读菜单](docs/images/showcase/v1.3.0/reading-zh.webp)

<a id="downloads"></a>

## 下载与文档

[下载最新版](https://github.com/sobranie2406/modureader/releases/latest) · [Gitee 镜像](https://gitee.com/sobranie2406/modureader/releases) · [安装指南](docs/RELEASING.md) · [更新记录](docs/RELEASE_NOTES.md)

[功能说明](docs/FEATURES_zh.md) · [设置指南](docs/SETTINGS_zh.md) · [全部文档](docs/README.md) · [示例电子书](docs/examples/modu-reading-demo.epub)

Linux 提供 Debian 13 的 x64 和 ARM64 `.deb`。从 1.3.12 起，Ubuntu 24.04、26.04 和 Arch Linux 共用同一个 x64 AppImage。Ubuntu 24.04 需启用官方 Bubblewrap 配置。 [AppImage 安装说明](docs/RELEASING.md#linux-x64-appimage)

<a id="features"></a>

## 个人版功能

- 本地书库：导入、文件夹、排序、筛选、置顶及书籍资料编辑。
- 阅读：多格式阅读、字体与排版、主题、自定义 CSS、目录、搜索和书签。
- PDF 与扫描书：原页阅读、裁边、缩放、OCR 及文字重排。
- 划词：复制、分享、选词搜索及兼容的插件动作。
- 数据：WebDAV／S3 同步、远程书库、备份及导入导出。
- 插件：保留管理、私密书库、文字整理、网页采集等基础能力；拒绝要求已移除功能的插件。

个人版功能边界在 `lib/config/reader_features.dart` 中固定，旧设置或插件不能重新启用已移除的能力。为保持书库迁移与同步兼容，数据库结构、原有用户记录及部分共用依赖和旧模块源码仍保留。本版未执行用户数据清理。

仓库中的插件示例包含阅读统计卡、批注整理、AI 批注助手、生词本与章节速览；它们依赖已移除能力，不适用于个人版。示例不等于当前已审核上架的插件清单。

## 交流与反馈

[Telegram 频道](https://t.me/Modureader) · [Telegram 讨论群](https://t.me/ModuReaderDiscussion) · **QQ 交流群：1009765685**

提交 Bug 或功能建议：[GitHub Issues](https://github.com/sobranie2406/modureader/issues/new/choose) · [在线反馈表](https://docs.qq.com/smartsheet/form/dxaiuhjrhCar%2Ft00i2h%2FvI8Bvs?tab=t00i2h)

## 插件开发

插件源码、安装包与上架目录统一维护在 [Modu Plugin](https://github.com/sobranie2406/modu-plugin)。

- 功能、规则、依赖和配置随插件包独立更新。宿主提供稳定的通用接口，只有新增底层能力时才需要升级默读。
- 经审核的插件可通过清单声明所需的更广权限和资源额度，按能力与版本检查启用。
- 入口和设置集中在「插件」及插件详情；书籍、阅读菜单只显示插件声明的动作，停用或卸载时撤下。
- 正式使用需审核上架并校验签名。本机「开发者调试」默认关闭，可临时调试未审核包，关闭调试或重启后清除。

[开发规范](docs/development/plugin-development.md) · [运行接口](docs/development/plugin-script-runtime.md) · [审核与上架](docs/development/plugin-trust.md)

## 参与项目

欢迎提交问题、改进代码或完善文档。如果默读对你有帮助，也欢迎点一个 Star。

[参与贡献](CONTRIBUTING_zh.md) · [构建与打包](docs/RELEASING.md) · [隐私说明](PRIVACY_zh.md) · [安全报告](SECURITY_zh.md)

<a href="https://www.star-history.com/?repos=sobranie2406%2Fmodureader&amp;type=date&amp;legend=top-left">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=sobranie2406%2Fmodureader&amp;type=date&amp;theme=dark&amp;legend=top-left" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=sobranie2406%2Fmodureader&amp;type=date&amp;legend=top-left" />
    <img alt="默读 GitHub Star 数量随时间变化的趋势图" src="https://api.star-history.com/chart?repos=sobranie2406%2Fmodureader&amp;type=date&amp;legend=top-left" width="800" />
  </picture>
</a>

## 开源许可

默读按 **GPL-3.0-or-later** 发布，基于 Anx Reader，并包含 ReadAny 的相关代码。原项目的版权与许可均予以保留。

[项目许可](LICENSE) · [Anx Reader 许可](LICENSES/Anx-Reader-MIT.txt) · [ReadAny 许可](LICENSES/ReadAny-GPL-3.0-or-later.txt) · [上游与修改说明](UPSTREAM.md) · [第三方声明](NOTICE)

## 1.3.6 更新

Mac、Windows 和 Linux 保持分架构安装包，兼容旧版自动更新；修复部分 EPUB 弹出注释内容错误，支持书中图片连续浏览、文字／整段过滤、重排 CSS 和点击翻页，恢复 PDF 滑动翻页，并改进阅读同步提示、字典资源导入及鸿蒙书架兼容。
