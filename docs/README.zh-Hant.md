<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <strong>繁體中文</strong> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope 是一款透明、無邊框的 macOS 桌面頻譜小工具</p>

[![播放《テトリス》時，160 根漸層頻譜柱隨音樂起伏，峰值橫線緩緩落下](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ 觀看完整示範</strong></a> · <em>錄製時播放<a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">《テトリス》</a> · 約 1 分鐘 · 無聲錄影</em></p>

[**下載 macOS 通用版 1.3**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [所有版本](https://github.com/ZinWang2000/Oscilloscope/releases)

## 安裝與授權

1. 在 macOS 14.2 或以上版本打開 DMG。這個安裝檔同時原生支援 Apple 晶片和 Intel Mac。
2. 將 Oscilloscope 拖到「應用程式」檔案夾，退出磁碟映像檔。如果舊版仍在執行，請先結束舊版，再從「應用程式」打開新版。
3. 依照提示允許錄製系統音訊，然後播放音樂。頻譜會出現在螢幕底部中央。點按選單列的波形圖示即可打開設定，Dock 中不會顯示 App 圖示。

**隱私權**　App 只在這部 Mac 的記憶體中分析系統音訊，不使用麥克風，也不會儲存或上傳音訊。暫停、隱藏頻譜、讓 Mac 進入睡眠或結束 App 時，都會停止擷取。

**簽署方式**　此版本使用本機臨時簽章，尚未經過 Apple 公證。如果 macOS 無法驗證開發者，請確認下載來源，並參閱 [Apple 的說明](https://support.apple.com/zh-tw/102445)。

## 切換語言

從選單列打開「語言」，或在頻譜上按一下滑鼠右鍵，選擇地球圖示。「跟隨系統」會按照 macOS 的偏好語言順序，選用第一個支援的語言。如果都不支援，則使用英文。15 種語言均以原文顯示，切換後立即生效，並在下次啟動時保留。系統權限對話框的語言由 macOS 決定。

## 桌面操作

| 操作 | 效果 |
| --- | --- |
| 點按頻譜 | 暫停或繼續擷取，音樂會繼續播放。 |
| 拖移頻譜 | 移動小工具。放開時，頻譜會留在桌面的可見範圍內。 |
| 鎖定位置 | 避免誤拖，仍可點按或按右鍵。 |
| 滑鼠穿透 | 點按會傳遞到下方視窗。可從選單列關閉。 |
| 永遠置頂 | 關閉後，頻譜會留在桌面層。 |
| 移至螢幕底部中央 | 先解除位置鎖定，即可移回預設位置。 |
| 隱藏頻譜 | 停止擷取並隱藏小工具。從選單列選擇「顯示頻譜」即可恢復。 |

提供 12 種漸層配色和 70% 至 200% 的六種大小。可以開關峰值標記，或調整 −12 至 +24 dB 的頻譜增益，不會改變播放音量。支援的螢幕最高可達 120 FPS。

從選單列或在頻譜上按一下滑鼠右鍵，選擇「不透明度」。拖移滑桿即可在 10% 到 100% 之間以 1% 為單位調整，並即時預覽效果。也可直接選擇 20%、40%、60%、80% 或 100%。預設值為 100%，下次啟動時會保留上次的設定。

從選單列開啟「**頻譜插值**」，或在頻譜上按右鍵選取此項目。預設使用「**高精度插值**」，也可選擇「**線性插值**」或「**關閉**」。設定會立即生效並自動儲存。插值只套用於頻寬小於相鄰 FFT 頻點間距的頻譜柱，讓低音的變化更清楚。其他頻譜柱和分析視窗的長度維持不變。

## 常見問題

**頻譜沒有反應？** 請先查看選單頂端的擷取狀態。如果已暫停，選擇「繼續擷取」。從「系統音訊權限…」允許 Oscilloscope 錄製系統音訊，再選擇「重新連接音訊」。如果 macOS 要求重新打開 App，請依照提示操作。更換音訊裝置或喚醒 Mac 後若沒有反應，也可重新連接。

**找不到或無法點按頻譜？** 從選單列顯示頻譜，取消「滑鼠穿透」及「鎖定位置」，選擇「移至螢幕底部中央」，再開啟「永遠置頂」。

## 編譯與測試

安裝完整的 Xcode 後，即可在原始碼目錄中依照命令列編譯與測試說明操作。無需 Xcode 專案檔或第三方函式庫。

<details>
<summary>從原始碼編譯本機版本</summary>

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
<summary>執行獨立測試</summary>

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

## 授權條款

本專案採用 [Apache License 2.0](../LICENSE) 授權。

> *本開放原始碼授權條款僅適用於本軟體，不涵蓋上方示範影片中使用的歌曲[《テトリス》](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn)。請大家支持創作者「**柊マグネタイト**」！*
