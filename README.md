<h1 align="center">Oscilloscope</h1>

<p align="center">
  <strong>简体中文</strong> · <a href="docs/README.zh-Hant.md">繁體中文</a> · <a href="docs/README.en.md">English</a> · <a href="docs/README.ja.md">日本語</a> · <a href="docs/README.ko.md">한국어</a> · <a href="docs/README.fr.md">Français</a> · <a href="docs/README.de.md">Deutsch</a> · <a href="docs/README.es.md">Español</a><br>
  <a href="docs/README.pt.md">Português</a> · <a href="docs/README.it.md">Italiano</a> · <a href="docs/README.ru.md">Русский</a> · <a href="docs/README.tr.md">Türkçe</a> · <a href="docs/README.id.md">Bahasa Indonesia</a> · <a href="docs/README.th.md">ไทย</a> · <a href="docs/README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope 是一款透明、无边框的 macOS 桌面频谱摆件</p>

[![播放《テトリス》时，160 根渐变频谱柱随音乐起伏，峰值横线缓缓落下](docs/spectrum-demo.png)](docs/demo.md)

<p align="center"><a href="docs/demo.md"><strong>▶ 观看完整演示</strong></a> · <em>录制时播放<a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">《テトリス》</a> · 约 1 分钟 · 无声录屏</em></p>

[**下载 macOS 通用版 1.3**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [所有版本](https://github.com/ZinWang2000/Oscilloscope/releases)

你可以把它放在 Dock 上方，选一套和壁纸相配的渐变，再打开**鼠标穿透**。点击频谱所在的区域时，仍然能操作下方的窗口。支持的屏幕最高可达 120 FPS。

## 安装与授权

1. 在 [GitHub Releases](https://github.com/ZinWang2000/Oscilloscope/releases/latest) 的 **Assets** 中下载以 `.dmg` 结尾的安装包。
2. 双击打开镜像，把 Oscilloscope 拖到右侧的「应用程序」文件夹。复制完成后推出镜像。
3. 从「应用程序」启动 Oscilloscope，按系统提示允许录制系统音频。
4. 播放一首歌，频谱会出现在屏幕底部中央。点击菜单栏的波形图标即可打开设置，Dock 中没有应用图标。

**兼容性**　通用版包含 Apple 芯片（`arm64`）和 Intel（`x86_64`）的原生代码，macOS 会自动选择。两种架构都需要 macOS 14.2 或更高版本。旧款 Intel Mac 可查阅 [Apple 的 macOS Sonoma 兼容机型列表](https://support.apple.com/zh-cn/105113)。

**签名说明**　1.3 版使用本地临时签名，未使用 Developer ID 签名，也未经过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。请核对下载来源，参阅 [Apple 的应用打开说明](https://support.apple.com/zh-cn/102445)。

**音频与隐私**　Oscilloscope 只在本机内存中分析系统播放的声音。它不使用麦克风，不保存或上传音频。暂停、隐藏频谱、电脑睡眠或退出应用时，采集会停止。

## 切换语言

点击菜单栏的波形图标，或右键点击频谱，打开带有地球图标的「语言」菜单。

- **跟随系统**默认开启。应用按 macOS 的首选语言顺序匹配，找不到支持的语言时使用英语。
- **手动切换**时，直接点选语言的原文名称。15 种语言都能立即生效，重启应用后会保留选择。切换不会中断音频采集。
- 系统权限弹窗的语言由 macOS 决定。

## 桌面操作

点击菜单栏的波形图标，或在频谱上右键单击，即可打开菜单。窗口位置、配色和频谱参数会保存在本机。

| 操作 | 效果 |
| --- | --- |
| 单击频谱 | 暂停采集并保留当前画面，再点一次继续。音乐照常播放。 |
| 拖动频谱 | 移动摆件。松手时，超出屏幕可用区域的部分会被移回屏幕内。 |
| 位置锁定 | 防止误拖，仍可单击暂停或右键打开菜单。 |
| 鼠标穿透 | 所有点击交给下方窗口。要恢复交互，从菜单栏取消勾选。 |
| 始终置顶 | 默认开启。关闭后，频谱会留在桌面层。 |
| 移到屏幕底部中央 | 将摆件放回默认位置。使用前请先解除位置锁定。 |
| 隐藏频谱 | 收起摆件并停止采集。通过菜单栏的「显示频谱」找回。 |

**外观**　「渐变配色」提供 12 套带色带预览的配色，默认使用「极光海岸」。在「显示大小」中可选 70%、85%、100%、125%、150% 或 200%。取消勾选「峰值横线」即可只保留柱体。

**不透明度**　从菜单栏或频谱的右键菜单打开「不透明度」。拖动滑块，按 1% 的步长在 10%～100% 之间调节，柱体和峰值横线会实时变化。也可以直接选 20%、40%、60%、80% 或 100%。默认值为 100%，下次启动会保留上次的选择。

**频谱插值**　从菜单栏或频谱的右键菜单打开「频谱插值」。默认使用「高精度插值」，也可以选择「线性插值」或「关闭」。切换立即生效，下次启动会保留选择。

当几根相邻的低频柱子总是一起升降时，开启插值能让你更容易看清低音的变化。只有带宽小于一个 FFT 频点间隔的柱子会插值，其余柱子和分析窗口时长保持不变。

**频谱增益**　如果声音很轻，试试 +6 dB。如果柱子经常顶到上沿，试试 −6 dB。共 7 档，从 −12 dB 到 +24 dB，默认 0 dB。增益只影响柱高，系统音量保持不变。

## 常见问题

**正在播放音乐，为什么频谱没有动？**

先查看菜单顶部的采集状态。如果已暂停，选择「继续采集」。如果尚未授权，选择「系统音频权限…」，在系统设置中允许 Oscilloscope 录制系统音频，然后选择「重新连接音频」。若 macOS 要求退出并重开应用，请按提示操作。切换构建版本或重新签名后，系统可能再次请求授权。

**切换耳机或唤醒 Mac 后没有反应怎么办？**

应用会在默认输出设备变更或电脑唤醒后尝试重连。若仍没有反应，确认新的输出设备能正常播放声音，再从菜单栏选择「重新连接音频」。

**怎么找回看不见或点不到的摆件？**

从菜单栏选择「显示频谱」，取消「鼠标穿透」和「位置锁定」，再选择「移到屏幕底部中央」。如果其他窗口遮住了摆件，开启「始终置顶」。

## 构建与测试

仓库包含[应用源码](Oscilloscope)和[独立测试](Tests)。安装完整的 Xcode 后，可在仓库根目录用命令行构建，无需 Xcode 工程文件或第三方依赖。命令行构建的开发版使用独立的应用标识和系统默认图标。测试不会采集音频，窗口测试需要登录 macOS 图形桌面。

<details>
<summary>从源码构建本机版本</summary>

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
app=.build/Oscilloscope.app
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp -R Oscilloscope/*.lproj "$app/Contents/Resources/"
cp LICENSE "$app/Contents/Resources/LICENSE"
xcrun swiftc -O -swift-version 5 -target "$(uname -m)-apple-macosx14.2" \
  -import-objc-header Oscilloscope/SpectrumAtomic.h Oscilloscope/*.swift \
  -o "$app/Contents/MacOS/Oscilloscope"
plutil -convert xml1 -o "$app/Contents/Info.plist" - <<'JSON'
{
  "CFBundleIdentifier": "local.oscilloscope.dev",
  "CFBundleName": "Oscilloscope",
  "CFBundleExecutable": "Oscilloscope",
  "CFBundlePackageType": "APPL",
  "CFBundleDevelopmentRegion": "en",
  "CFBundleVersion": "4",
  "CFBundleShortVersionString": "1.3",
  "LSMinimumSystemVersion": "14.2",
  "LSUIElement": true,
  "NSAudioCaptureUsageDescription": "Oscilloscope analyzes system audio on this Mac to display a live spectrum. Audio is never saved or uploaded."
}
JSON
codesign --force --sign - "$app"
open "$app"
```

</details>

<details>
<summary>运行独立测试</summary>

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
mkdir -p .build
export CLANG_MODULE_CACHE_PATH="$PWD/.build/ModuleCache.noindex"
xcrun swiftc -O -swift-version 5 -import-objc-header Oscilloscope/SpectrumAtomic.h \
  Oscilloscope/SpectrumAnalyzer.swift Tests/AnalyzerTests.swift -o .build/AnalyzerTests
.build/AnalyzerTests
xcrun swiftc -O -swift-version 5 -import-objc-header Oscilloscope/SpectrumAtomic.h \
  Oscilloscope/SpectrumAnalyzer.swift Oscilloscope/Localization.swift Oscilloscope/Appearance.swift \
  Oscilloscope/SpectrumView.swift Tests/PanelTests.swift -o .build/PanelTests
.build/PanelTests
xcrun swiftc -swift-version 5 Oscilloscope/Localization.swift Tests/LocalizationTests.swift \
  -o .build/LocalizationTests
.build/LocalizationTests
```

</details>

## 许可证

本项目采用 [Apache License 2.0](LICENSE) 许可。

> *开源协议仅适用于本软件，不包含上方演示视频所采用的[《テトリス》](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn)，请大家去支持作者「**柊マグネタイト**」*
