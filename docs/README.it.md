<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <strong>Italiano</strong> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope è un visualizzatore di spettro audio trasparente e senza bordi per la scrivania di macOS.</p>

[![160 barre sfumate si muovono al ritmo di «テトリス» e gli indicatori di picco scendono lentamente](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Guarda la demo completa</strong></a> · <em>Registrata durante la riproduzione di <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">«テトリス»</a> · Circa 1 min · Senza audio</em></p>

[**Scarica Oscilloscope 1.3 per macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Tutte le versioni](https://github.com/ZinWang2000/Oscilloscope/releases)

## Installazione e primo avvio

1. Apri il file DMG su macOS 14.2 o versioni successive. La stessa app funziona in modo nativo sia sui Mac con chip Apple sia sui Mac con processore Intel.
2. Chiudi eventuali versioni precedenti in esecuzione. Trascina Oscilloscope nella cartella Applicazioni, espelli l’immagine disco e avvia l’app dalla cartella Applicazioni.
3. Quando macOS lo richiede, consenti la registrazione dell’audio di sistema e avvia la riproduzione di un brano. Lo spettro appare in basso sullo schermo e l’icona a forma d’onda nella barra dei menu. L’app non ha un’icona nel Dock.

**Privacy** L’app analizza l’audio di sistema nella memoria del Mac. Non usa il microfono e non salva né invia l’audio. L’acquisizione si interrompe quando la metti in pausa, nascondi lo spettro, metti il Mac in stop o esci dall’app.

**Firma** L’app è firmata localmente e non è stata autenticata da Apple. Se macOS non riesce a verificare l’identità dello sviluppatore, verifica la provenienza del file e consulta le [indicazioni di Apple](https://support.apple.com/it-it/102445).

## Scegliere la lingua

Apri **Lingua** dalla barra dei menu oppure fai clic con il tasto destro sullo spettro e scegli l’icona del globo. **Usa la lingua di sistema** seleziona la prima lingua supportata nell’elenco delle preferenze di macOS. Se nessuna è supportata, l’app usa l’inglese. Puoi anche selezionare una delle 15 lingue, ciascuna indicata con il proprio nome originale. La modifica è immediata e la scelta viene mantenuta agli avvii successivi. La lingua delle richieste di autorizzazione di sistema è gestita da macOS.

## Comandi sulla scrivania

| Comando | Funzione |
| --- | --- |
| Clic | Blocca o riavvia lo spettro senza interrompere la riproduzione audio. |
| Trascinamento | Sposta il widget. Quando lo rilasci, rimane nell’area visibile della scrivania. |
| Blocca posizione | Impedisce di spostare il widget, ma consente di fare clic. |
| Lascia passare i clic | Invia i clic alla finestra sottostante. Disattiva l’opzione dalla barra dei menu. |
| Sempre in primo piano | Disattiva l’opzione per mantenere lo spettro sulla scrivania. |
| Posiziona in basso al centro | Sblocca prima la posizione per tornare alla collocazione predefinita. |
| Nascondi spettro | Interrompe l’acquisizione e nasconde il widget. Scegli **Mostra spettro** dalla barra dei menu per visualizzarlo di nuovo. |

Puoi scegliere tra 12 sfumature e sei dimensioni dal 70% al 200%. Mostra o nascondi gli indicatori di picco e regola il guadagno dello spettro da −12 a +24 dB senza modificare il volume di riproduzione. Sui display compatibili lo spettro si aggiorna fino a 120 volte al secondo.

Scegli **Opacità** dalla barra dei menu o dal menu che si apre facendo clic con il tasto destro sullo spettro. Trascina il cursore dal 10% al 100% a passi dell’1% per vedere subito il risultato. Puoi anche selezionare direttamente il 20%, 40%, 60%, 80% o 100%. Il valore predefinito è 100%. L’app ricorda la tua ultima scelta.

Apri **Interpolazione dello spettro** dalla barra dei menu o con un clic destro sullo spettro. L’opzione predefinita è **Interpolazione ad alta precisione**. Puoi anche scegliere **Interpolazione lineare** o **Disattivata**. L’app applica subito la scelta e la memorizza. Per rendere più visibili le variazioni dei bassi, interpola solo le barre la cui banda è più stretta della distanza tra due frequenze adiacenti della FFT. Le altre barre e la durata della finestra di analisi restano invariate.

## Risoluzione dei problemi

**Lo spettro non si muove?** Controlla lo stato dell’acquisizione in cima al menu. Se è in pausa, scegli **Riprendi acquisizione**. Apri **Autorizzazioni audio di sistema…**, consenti la registrazione per Oscilloscope e seleziona **Riconnetti l’audio**. Se macOS lo richiede, riapri l’app. Se necessario, riconnetti l’audio dopo aver cambiato dispositivo audio o riattivato il Mac.

**Non trovi il widget o non riesci a fare clic?** Dalla barra dei menu mostra lo spettro, disattiva **Lascia passare i clic** e **Blocca posizione**, seleziona **Posiziona in basso al centro** e attiva **Sempre in primo piano**.

## Compilazione e test

Il repository contiene i sorgenti dell’app e dei test. Dopo aver installato Xcode, segui le istruzioni per compilare ed eseguire i test dalla riga di comando. Non servono un progetto Xcode o librerie di terze parti.

<details>
<summary>Compilare l’app dai sorgenti</summary>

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
<summary>Eseguire i test</summary>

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

## Licenza

Oscilloscope è distribuito con licenza [Apache License 2.0](../LICENSE).

> *La licenza open source si applica solo al software. Non copre il brano [«テトリス»](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) riprodotto durante la registrazione della demo qui sopra. Sostieni il suo autore, **柊マグネタイト**.*
