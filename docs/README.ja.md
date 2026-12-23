<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <strong>日本語</strong> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope は、macOS のデスクトップに音声スペクトラムを表示する、透明で枠のないウィジェットです。</p>

[![「テトリス」に合わせて上下する160本のグラデーションバーと、ゆっくり下がるピークマーカー](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ デモ全編を見る</strong></a> · <em>録画時の再生曲<a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">「テトリス」</a> · 約1分 · 音声なし</em></p>

[**macOS 版 Oscilloscope 1.3 をダウンロード**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [すべてのリリース](https://github.com/ZinWang2000/Oscilloscope/releases)

## インストールと初回起動

1. macOS 14.2 以降で DMG ファイルを開きます。同じアプリが Apple シリコン搭載 Mac と Intel 搭載 Mac の両方でネイティブに動作します。
2. Oscilloscope を「アプリケーション」フォルダにドラッグし、ディスクイメージを取り出します。旧バージョンを実行中の場合は終了してから、「アプリケーション」で新しいバージョンを開きます。
3. 確認画面でシステムオーディオの録音を許可し、音楽を再生します。画面下部にスペクトラムが、メニューバーに波形のアイコンが表示されます。Dock にアイコンは表示されません。

**プライバシー**　音声の解析は Mac のメモリ内で行います。マイクは使用せず、音声の保存やアップロードも行いません。取り込みの一時停止、スペクトラムの非表示、Mac のスリープ、アプリの終了に伴い、音声の取り込みが止まります。

**署名**　このアプリはローカルで署名されており、Apple の公証は受けていません。macOS で開発元を確認できない場合は、ダウンロード元を確認し、[Apple の案内](https://support.apple.com/ja-jp/102445)をご覧ください。

## 言語を選ぶ

メニューバーの波形アイコンから「**言語**」を開きます。スペクトラムを右クリックし、地球儀のアイコンを選んでも開けます。「**システム設定に従う**」では、macOS の優先する言語のうち、対応する最上位の言語を使用します。該当する言語がない場合は英語で表示します。15 言語から手動で選ぶこともできます。各言語名はその言語で表示されます。変更はすぐに反映され、次回の起動時にも保持されます。アクセス許可のダイアログの表示言語は macOS が決定します。

## デスクトップでの操作

| 操作 | 動作 |
| --- | --- |
| クリック | 音楽の再生を続けたまま、スペクトラムの表示を一時停止または再開します。 |
| ドラッグ | ウィジェットを移動します。手を放すとデスクトップの表示範囲内に収まります。 |
| 位置を固定 | ドラッグでの移動を防ぎます。クリック操作は引き続き使えます。 |
| クリックを透過 | 背後のウインドウにクリックを渡します。解除するにはメニューバーを使います。 |
| 常に最前面に表示 | オフにするとスペクトラムはデスクトップに表示されます。 |
| 画面下部の中央に移動 | 位置の固定を解除してから選ぶと、初期位置に戻ります。 |
| スペクトラムを隠す | 音声の取り込みを停止し、ウィジェットを隠します。メニューバーから「**スペクトラムを表示**」を選ぶと再表示できます。 |

グラデーションは 12 種類、表示サイズは 70% から 200% までの 6 段階から選べます。ピークマーカーの表示を切り替えたり、再生音量を変えずにスペクトラムのゲインを −12 から +24 dB の範囲で調整したりできます。対応ディスプレイでは最大 120 FPS で描画します。

メニューバーまたはスペクトラムの右クリックメニューで「不透明度」を選びます。スライダーを動かすと、10% から 100% まで 1% 刻みで調整でき、変化をその場で確認できます。20%、40%、60%、80%、100% から直接選ぶこともできます。初期値は 100% で、次回の起動時にも前回の設定が引き継がれます。

メニューバーまたはスペクトラムの右クリックメニューから「**スペクトラム補間**」を開きます。初期設定は「**高精度補間**」で、「**線形補間**」と「**オフ**」も選べます。変更はすぐに反映され、次回の起動時にも保持されます。低音の変化を見やすくするため、表示する帯域幅が FFT の周波数間隔より狭いバーだけを補間します。他のバーの表示や分析窓の長さは変わりません。

## トラブルシューティング

**スペクトラムが動かない場合**　メニュー上部の取り込み状況を確認し、一時停止中なら「**取り込みを再開**」を選びます。「**システムオーディオの録音権限…**」から Oscilloscope に録音を許可し、「**オーディオに再接続**」を選びます。macOS の指示があればアプリを開き直してください。オーディオ機器の切り替え後やスリープ解除後に反応しない場合も、再接続をお試しください。

**ウィジェットが見つからない、またはクリックできない場合**　メニューバーからスペクトラムを表示し、「クリックを透過」と「位置を固定」をオフにします。「画面下部の中央に移動」を選び、「**常に最前面に表示**」をオンにしてください。

## ビルドとテスト

このリポジトリにはアプリとテストのソースコードが含まれています。Xcode をインストールし、コマンドラインでのビルドとテストの手順に従ってください。Xcode プロジェクトやサードパーティ製ライブラリは不要です。

<details>
<summary>ソースからビルドする</summary>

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
<summary>テストを実行する</summary>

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

## ライセンス

Oscilloscope は [Apache License 2.0](../LICENSE) のもとで公開されています。

> *このオープンソースライセンスは本ソフトウェアにのみ適用されます。上のデモ動画で使用した楽曲[「テトリス」](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn)は対象外です。作者の **柊マグネタイト** さんをぜひ応援してください。*
