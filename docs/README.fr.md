<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <strong>Français</strong> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope est un visualiseur de spectre audio transparent et sans bordure pour le bureau de macOS.</p>

[![160 barres en dégradé réagissent au morceau « テトリス » tandis que les repères de crête redescendent doucement](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Voir la démo complète</strong></a> · <em><a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">« テトリス »</a> jouait pendant l’enregistrement · Environ 1 min · Sans son</em></p>

[**Télécharger Oscilloscope 1.3 pour macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Toutes les versions](https://github.com/ZinWang2000/Oscilloscope/releases)

## Installation et premiers pas

1. Sur macOS 14.2 ou version ultérieure, ouvrez le fichier DMG. La même application fonctionne en mode natif sur les Mac à puce Apple et les Mac à processeur Intel.
2. Quittez toute version déjà ouverte. Faites glisser Oscilloscope dans le dossier Applications, éjectez l’image disque, puis lancez l’app depuis ce dossier.
3. Autorisez l’enregistrement de l’audio du système à la demande de macOS, puis lancez de la musique. Le spectre apparaît en bas de l’écran et une icône en forme d’onde s’affiche dans la barre des menus. L’app n’a pas d’icône dans le Dock.

**Confidentialité** L’app analyse l’audio du système dans la mémoire de votre Mac. Elle n’utilise pas le microphone et ne sauvegarde ni ne transmet le son. La capture s’arrête si vous la suspendez, masquez le spectre, mettez votre Mac en veille ou quittez l’app.

**Signature** L’app est signée localement et n’a pas été notariée par Apple. Si macOS ne peut pas vérifier l’identité du développeur, vérifiez la provenance du fichier et consultez [les conseils d’Apple](https://support.apple.com/fr-fr/102445).

## Choisir la langue

Ouvrez **Langue** dans la barre des menus ou faites un clic droit sur le spectre et sélectionnez l’icône en forme de globe. **Langue du système** utilise la première langue prise en charge dans vos préférences macOS. Si aucune ne convient, l’app utilise l’anglais. Vous pouvez aussi sélectionner manuellement l’une des 15 langues, chacune indiquée par son nom d’origine. Le changement est immédiat et votre choix est conservé au prochain lancement. macOS détermine la langue des demandes d’autorisation du système.

## Commandes du bureau

| Commande | Effet |
| --- | --- |
| Clic | Fige ou relance le spectre sans interrompre la lecture audio. |
| Glisser | Déplace le widget. Quand vous le relâchez, il reste dans la zone visible du bureau. |
| Verrouiller la position | Empêche le déplacement tout en laissant les clics actifs. |
| Laisser passer les clics | Transmet les clics à la fenêtre située dessous. Désactivez cette option dans la barre des menus. |
| Toujours au premier plan | Désactivez cette option pour garder le spectre sur le bureau. |
| Placer en bas au centre | Déverrouillez d’abord la position pour retrouver l’emplacement par défaut. |
| Masquer le spectre | Arrête la capture et masque le widget. Choisissez **Afficher le spectre** dans la barre des menus pour le faire réapparaître. |

Choisissez parmi 12 dégradés et six tailles de 70 % à 200 %. Affichez ou masquez les repères de crête et réglez le gain du spectre de −12 à +24 dB sans changer le volume de lecture. L’affichage atteint 120 images par seconde sur les écrans compatibles.

Sélectionnez **Opacité** dans la barre des menus ou faites un clic droit sur le spectre pour accéder à cette option. Faites glisser le curseur de 10 % à 100 % par pas de 1 % pour voir le résultat en direct. Vous pouvez aussi choisir directement 20 %, 40 %, 60 %, 80 % ou 100 %. La valeur par défaut est de 100 %. L’app mémorise votre dernier choix.

Ouvrez **Interpolation du spectre** depuis la barre des menus ou par un clic droit sur le spectre. Le réglage par défaut est **Interpolation de haute précision**. Vous pouvez aussi choisir **Interpolation linéaire** ou **Désactivée**. L’app applique et mémorise immédiatement votre choix. Pour mieux faire ressortir les variations des basses, elle interpole uniquement les barres dont la bande est plus étroite que l’écart entre deux fréquences FFT voisines. Les autres barres et la durée de la fenêtre d’analyse restent inchangées.

## Dépannage

**Le spectre ne bouge pas ?** Vérifiez l’état de la capture en haut du menu. Si elle est en pause, choisissez **Reprendre la capture**. Ouvrez **Autorisations audio du système…**, autorisez l’enregistrement pour Oscilloscope, puis choisissez **Reconnecter l’audio**. Relancez l’app si macOS le demande. Si nécessaire, reconnectez l’audio après un changement de périphérique ou une sortie de veille.

**Le widget est introuvable ou ne répond pas aux clics ?** Dans la barre des menus, affichez le spectre, désactivez **Laisser passer les clics** et **Verrouiller la position**, choisissez **Placer en bas au centre** et activez **Toujours au premier plan**.

## Compilation et tests

Le dépôt contient le code source de l’app et des tests. Une fois Xcode installé, suivez les instructions de compilation et de test en ligne de commande. Aucun projet Xcode ni aucune bibliothèque tierce ne sont nécessaires.

<details>
<summary>Compiler l’application à partir des sources</summary>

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
<summary>Exécuter les tests</summary>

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

## Licence

Oscilloscope est distribué sous la licence [Apache License 2.0](../LICENSE).

> *La licence open source s’applique uniquement au logiciel. Elle ne couvre pas le morceau [« テトリス »](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) joué pendant l’enregistrement de la démo ci-dessus. Soutenez son auteur, **柊マグネタイト**.*
