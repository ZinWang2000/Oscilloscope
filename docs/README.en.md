<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <strong>English</strong> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope is a transparent, borderless audio spectrum widget for the macOS desktop.</p>

[![160 gradient bars respond to “テトリス” as the peak markers drift down](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Watch the full demo</strong></a> · <em>Recorded while playing <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">“テトリス”</a> · About 1 min · No audio</em></p>

[**Download Oscilloscope 1.3 for macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [All releases](https://github.com/ZinWang2000/Oscilloscope/releases)

## Install and get started

1. On macOS 14.2 or later, open the DMG. The same download runs natively on Apple silicon and Intel Macs.
2. Drag Oscilloscope into Applications, eject the disk image, and launch the app from Applications. Quit any older copy first.
3. Allow system audio recording when prompted and play some music. Look for the spectrum near the bottom of your screen and the waveform icon in the menu bar. There is no Dock icon.

**Privacy** The app analyzes system audio in memory on your Mac. It does not use the microphone, save audio, or upload it. Capture stops when you pause, hide the spectrum, put your Mac to sleep, or quit.

**Signing** The app is signed locally and has not been notarized by Apple. If macOS cannot verify the developer, check the download source and read [Apple’s guidance](https://support.apple.com/en-us/102445).

## Choose a language

Open **Language** in the menu bar or right-click the spectrum and choose the globe icon. **Follow system** uses the first supported language in your macOS preferences, falling back to English. Choose any of the 15 languages by its native name. Changes take effect immediately and persist across launches. macOS controls the language of system permission dialogs.

## Desktop controls

| Control | What it does |
| --- | --- |
| Click | Freeze or resume the spectrum while audio keeps playing. |
| Drag | Move the widget. When released, it stays within the visible desktop. |
| Lock position | Prevent dragging while keeping click actions available. |
| Click-through | Send clicks to the window below. Turn this off from the menu bar. |
| Always on top | Turn off to keep the spectrum on the desktop. |
| Move to bottom center | Unlock the position first to return to the default location. |
| Hide spectrum | Stop capture and hide the widget. Choose **Show spectrum** in the menu bar to bring it back. |

Choose from 12 gradients and six sizes from 70% to 200%. Toggle peak markers or change the spectrum gain from −12 to +24 dB without changing playback volume. The display supports up to 120 FPS on compatible screens.

Choose **Opacity** from the menu bar or by right-clicking the spectrum. Drag the slider from 10% to 100% in 1% steps to preview changes in real time, or pick 20%, 40%, 60%, 80% or 100%. The default is 100%. The app remembers your choice between launches.

Open **Spectrum interpolation** from the menu bar or by right-clicking the spectrum. **High-precision interpolation** is on by default. You can switch to **Linear interpolation** or **Off**. Changes take effect immediately and persist across launches.

If neighboring bars tend to move together, interpolation makes changes in the bass easier to see. It applies only to bars narrower than the spacing between FFT bins. Other bars and the analysis window duration stay the same.

## Troubleshooting

**No movement?** Check the capture status at the top of the menu. Select **Resume capture** if paused. Open **System audio permissions…**, allow recording for Oscilloscope, then select **Reconnect audio**. Relaunch if macOS requests it. Reconnect after changing audio devices or waking your Mac if necessary.

**Can’t find or click the widget?** Use the menu bar to show the spectrum, turn off click-through and position lock, move it to the bottom center, and turn on **Always on top**.

## Build and test

The repository contains the application and test sources. With Xcode installed, follow the command-line build and test instructions. No Xcode project or third-party libraries are required.

<details>
<summary>Build the app from source</summary>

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
<summary>Run the tests</summary>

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

## License

Oscilloscope is licensed under the [Apache License 2.0](../LICENSE).

> *The open source license applies only to the software. It does not cover the song [“テトリス”](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) played during the recording of the demo above. Please support its creator, **柊マグネタイト**.*
