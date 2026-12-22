<h1 align="center">Oscilloscope</h1>

<p align="center">把 Mac 正在播放的声音，变成桌面上的一排实时频谱。</p>
<p align="center"><strong>macOS 14.2+</strong> · Apple 芯片与 Intel · 最高 120 FPS · Swift / AppKit</p>

<p align="center">
  <a href="https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.0/Oscilloscope-1.0-Universal.dmg"><strong>下载 macOS 通用版 1.0</strong></a>
  &nbsp; · &nbsp; <a href="https://github.com/ZinWang2000/Oscilloscope/releases">所有版本</a>
</p>

Oscilloscope 是一个透明、无边框的 macOS 桌面小摆件。播放音乐或视频时，左侧的柱子显示低音，右侧显示高音。每根柱子从同一条底线向上跳动，顶部的小横线会在峰值短暂停留，然后缓缓落下。

你可以把它放在 Dock 上方，选一套和壁纸相配的渐变，再打开**鼠标穿透**。点击频谱所在的区域时，仍然能操作下方的窗口。所有设置都能从菜单栏调整。

## 安装与授权

1. 在 [GitHub Releases](https://github.com/ZinWang2000/Oscilloscope/releases/latest) 的 **Assets** 中下载以 `.dmg` 结尾的安装包。
2. 双击打开镜像，把 Oscilloscope 拖到右侧的「应用程序」文件夹。复制完成后推出镜像。
3. 从「应用程序」启动 Oscilloscope，按系统提示允许录制系统音频。
4. 播放一首歌，频谱会出现在屏幕底部中央。点击菜单栏的波形图标即可打开设置，Dock 中没有应用图标。

**兼容性**　通用版包含 Apple 芯片（`arm64`）和 Intel（`x86_64`）的原生代码，macOS 会自动选择。两种架构都需要 macOS 14.2 或更高版本。旧款 Intel Mac 可查阅 [Apple 的 macOS Sonoma 兼容机型列表](https://support.apple.com/zh-cn/105113)。

**签名说明**　1.0 版使用本地临时签名，未使用 Developer ID 签名，也未经过 Apple 公证。首次打开时，macOS 可能提示无法验证开发者。请核对下载来源，参阅 [Apple 的应用打开说明](https://support.apple.com/zh-cn/102445)。

**音频与隐私**　Oscilloscope 只在本机内存中分析系统播放的声音。它不使用麦克风，不保存或上传音频。暂停、隐藏频谱、电脑睡眠或退出应用时，采集会停止。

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

**频谱增益**　如果声音很轻，试试 +6 dB。如果柱子经常顶到上沿，试试 −6 dB。共 7 档，从 −12 dB 到 +24 dB，默认 0 dB。增益只影响柱高，系统音量保持不变。

## 常见问题

**正在播放音乐，为什么频谱没有动？**

先查看菜单顶部的采集状态。如果已暂停，选择「继续采集」。如果尚未授权，选择「系统音频权限…」，在系统设置中允许 Oscilloscope 录制系统音频，然后选择「重新连接音频」。若 macOS 要求退出并重开应用，请按提示操作。切换构建版本或重新签名后，系统可能再次请求授权。

**切换耳机或唤醒 Mac 后没有反应怎么办？**

应用会在默认输出设备变更或电脑唤醒后尝试重连。若仍没有反应，确认新的输出设备能正常播放声音，再从菜单栏选择「重新连接音频」。

**怎么找回看不见或点不到的摆件？**

从菜单栏选择「显示频谱」，取消「鼠标穿透」和「位置锁定」，再选择「移到屏幕底部中央」。如果其他窗口遮住了摆件，开启「始终置顶」。

## 构建与测试

仓库包含[应用源码](Oscilloscope)和[独立测试](Tests)。安装完整的 Xcode 后，可在仓库根目录用命令行构建，无需 Xcode 工程文件或第三方依赖。

<details>
<summary>从源码构建本机版本</summary>

以下命令会在 `.build` 目录中生成适用于当前 Mac 的应用。这个开发版使用单独的应用标识和系统默认图标，首次运行时需要单独授予系统音频权限。

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
app=.build/Oscilloscope.app
mkdir -p "$app/Contents/MacOS"
xcrun swiftc -O -swift-version 5 -target "$(uname -m)-apple-macosx14.2" \
  -import-objc-header Oscilloscope/SpectrumAtomic.h Oscilloscope/*.swift \
  -o "$app/Contents/MacOS/Oscilloscope"
plutil -convert xml1 -o "$app/Contents/Info.plist" - <<'JSON'
{
  "CFBundleIdentifier": "local.oscilloscope.dev",
  "CFBundleName": "Oscilloscope",
  "CFBundleExecutable": "Oscilloscope",
  "CFBundlePackageType": "APPL",
  "CFBundleVersion": "1",
  "CFBundleShortVersionString": "1.0",
  "LSMinimumSystemVersion": "14.2",
  "LSUIElement": true,
  "NSAudioCaptureUsageDescription": "读取 Mac 正在播放的系统音频，实时显示桌面频谱。"
}
JSON
codesign --force --sign - "$app"
open "$app"
```

</details>

<details>
<summary>运行独立测试</summary>

[频谱测试](Tests/AnalyzerTests.swift)检查音频分析和参数切换。[窗口测试](Tests/PanelTests.swift)检查设置迁移、鼠标穿透与窗口布局。两项测试都不会采集系统音频，窗口测试需要登录 macOS 图形桌面。

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
mkdir -p .build
export CLANG_MODULE_CACHE_PATH="$PWD/.build/ModuleCache.noindex"
xcrun swiftc -O -swift-version 5 -import-objc-header Oscilloscope/SpectrumAtomic.h \
  Oscilloscope/SpectrumAnalyzer.swift Tests/AnalyzerTests.swift -o .build/AnalyzerTests
.build/AnalyzerTests
xcrun swiftc -O -swift-version 5 -import-objc-header Oscilloscope/SpectrumAtomic.h \
  Oscilloscope/SpectrumAnalyzer.swift Oscilloscope/Appearance.swift \
  Oscilloscope/SpectrumView.swift Tests/PanelTests.swift -o .build/PanelTests
.build/PanelTests
```

</details>
