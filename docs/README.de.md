<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <strong>Deutsch</strong> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope ist eine transparente, rahmenlose Spektrumanzeige für den macOS-Schreibtisch.</p>

[![160 Balken mit Farbverlauf bewegen sich zu „テトリス“, während die Spitzenmarkierungen langsam sinken](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Ganze Demo ansehen</strong></a> · <em>Aufgenommen bei der Wiedergabe von <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">„テトリス“</a> · Ca. 1 Min. · Ohne Ton</em></p>

[**Oscilloscope 1.3 für macOS laden**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Alle Versionen](https://github.com/ZinWang2000/Oscilloscope/releases)

## Installation und erste Schritte

1. Öffne die DMG-Datei unter macOS 14.2 oder neuer. Dieselbe App läuft nativ auf Macs mit Apple-Chip und auf Intel-Macs.
2. Beende gegebenenfalls die ältere Version. Ziehe Oscilloscope in den Ordner „Programme“, wirf das Image aus und starte die App aus „Programme“.
3. Erlaube die Aufnahme von Systemaudio, wenn macOS dich dazu auffordert, und spiele Musik ab. Das Spektrum erscheint am unteren Bildschirmrand, das Wellensymbol in der Menüleiste. Im Dock erscheint kein Symbol.

**Datenschutz** Die App analysiert den Systemton im Arbeitsspeicher deines Mac. Sie greift nicht auf das Mikrofon zu und speichert oder überträgt keine Audiodaten. Die Erfassung stoppt, wenn du sie pausierst, das Spektrum ausblendest, den Mac in den Ruhezustand versetzt oder die App beendest.

**Signatur** Die App ist lokal signiert und wurde von Apple nicht notarisiert. Falls macOS den Entwickler nicht verifizieren kann, prüfe die Downloadquelle und lies die [Hinweise von Apple](https://support.apple.com/de-de/102445).

## Sprache wählen

Öffne **Sprache** über das Symbol in der Menüleiste oder klicke mit der rechten Maustaste auf das Spektrum und wähle den Eintrag mit dem Globus. Mit **Systemsprache verwenden** übernimmt die App die erste unterstützte Sprache aus der Liste deiner bevorzugten Sprachen in macOS. Falls keine davon unterstützt wird, verwendet sie Englisch. Du kannst auch eine der 15 Sprachen anhand ihres Eigennamens auswählen. Die Änderung gilt sofort und bleibt beim nächsten Start erhalten. Die Sprache der Systemdialoge für Zugriffsrechte bestimmt macOS.

## Bedienung auf dem Schreibtisch

| Aktion | Wirkung |
| --- | --- |
| Klicken | Hält die Anzeige an oder setzt sie fort. Die Tonwiedergabe läuft weiter. |
| Ziehen | Verschiebt das Spektrum. Beim Loslassen bleibt es im sichtbaren Bereich des Schreibtischs. |
| Position sperren | Verhindert das Verschieben. Klicken ist weiterhin möglich. |
| Klicks durchlassen | Leitet Klicks an das darunterliegende Fenster weiter. Diese Option lässt sich über die Menüleiste ausschalten. |
| Immer im Vordergrund | Schalte die Option aus, um das Spektrum auf dem Schreibtisch zu belassen. |
| Unten mittig platzieren | Setzt das Spektrum an seine Ausgangsposition zurück. Hebe zuerst die Positionssperre auf. |
| Spektrum ausblenden | Stoppt die Erfassung und blendet das Spektrum aus. Wähle in der Menüleiste **Spektrum einblenden**, um es wieder anzuzeigen. |

Wähle aus 12 Farbverläufen und sechs Größen von 70 % bis 200 %. Du kannst die Spitzenwerte markieren lassen und die Verstärkung der Anzeige von −12 bis +24 dB ändern. Die Wiedergabelautstärke bleibt gleich. Auf geeigneten Bildschirmen sind bis zu 120 Bilder pro Sekunde möglich.

Wähle **Deckkraft** über die Menüleiste oder im Kontextmenü des Spektrums. Mit dem Regler kannst du die Deckkraft in Schritten von 1 % zwischen 10 % und 100 % einstellen. Die Änderung ist sofort sichtbar. Du kannst auch direkt 20 %, 40 %, 60 %, 80 % oder 100 % wählen. Die Voreinstellung ist 100 %. Die App merkt sich deine letzte Auswahl.

Öffne **Spektralinterpolation** über die Menüleiste oder per Rechtsklick auf das Spektrum. Standardmäßig ist **Hochpräzise Interpolation** aktiviert. Du kannst auch **Lineare Interpolation** oder **Aus** wählen. Die App übernimmt deine Auswahl sofort und speichert sie. Damit du Veränderungen im Bass besser erkennst, interpoliert sie nur Balken, deren Frequenzbereich schmaler ist als der Abstand zwischen zwei benachbarten FFT-Frequenzen. Die übrigen Balken und die Dauer des Analysefensters bleiben unverändert.

## Fehlerbehebung

**Die Balken bewegen sich nicht?** Prüfe den Status oben im Menü. Wähle bei pausierter Erfassung **Erfassung fortsetzen**. Öffne **Zugriff auf Systemaudio…**, erlaube Oscilloscope die Aufnahme und wähle **Audio neu verbinden**. Starte die App neu, falls macOS dich dazu auffordert. Auch nach einem Wechsel des Audiogeräts oder dem Aufwachen aus dem Ruhezustand kann eine erneute Verbindung helfen.

**Das Spektrum ist verschwunden oder reagiert nicht auf Klicks?** Blende es über die Menüleiste ein. Deaktiviere **Klicks durchlassen** und **Position sperren**, wähle **Unten mittig platzieren** und aktiviere **Immer im Vordergrund**.

## Kompilieren und testen

Das Repository enthält den Quellcode der App und der Tests. Installiere Xcode und folge der Anleitung zum Kompilieren und Testen auf der Kommandozeile. Du brauchst weder eine Xcode-Projektdatei noch Bibliotheken von Drittanbietern.

<details>
<summary>App aus dem Quellcode erstellen</summary>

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
<summary>Tests ausführen</summary>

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

## Lizenz

Oscilloscope steht unter der [Apache License 2.0](../LICENSE).

> *Die Open-Source-Lizenz gilt nur für die Software. Sie umfasst nicht das Lied [„テトリス“](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn), das bei der Aufnahme der Demo lief. Bitte unterstütze den Urheber **柊マグネタイト**.*
