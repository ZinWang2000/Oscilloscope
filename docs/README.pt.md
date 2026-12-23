<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <strong>Português</strong> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">O Oscilloscope é um visualizador de espectro de áudio transparente e sem moldura para a secretária do macOS.</p>

[![160 barras em degradê acompanham «テトリス» enquanto os marcadores de pico descem lentamente](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Ver a demonstração completa</strong></a> · <em>Gravada enquanto tocava <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">«テトリス»</a> · Cerca de 1 min · Sem áudio</em></p>

[**Descarregar o Oscilloscope 1.3 para macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Todas as versões](https://github.com/ZinWang2000/Oscilloscope/releases)

## Instalação e primeiros passos

1. Abra o ficheiro DMG no macOS 14.2 ou posterior. A mesma aplicação funciona de forma nativa nos Mac com processador Apple ou Intel.
2. Feche qualquer versão anterior que esteja aberta. Arraste o Oscilloscope para a pasta Aplicações, ejete a imagem de disco e abra a aplicação a partir dessa pasta.
3. Quando o macOS pedir autorização para gravar o áudio do sistema, aceite e reproduza música. O espectro aparece na parte inferior do ecrã e o ícone em forma de onda na barra de menus. A aplicação não tem ícone na Dock.

**Privacidade** A aplicação analisa o áudio do sistema na memória do Mac. Não utiliza o microfone e não guarda nem envia o áudio. A captura é interrompida ao fazer uma pausa, ocultar o espectro, colocar o Mac em repouso ou sair da aplicação.

**Assinatura** A aplicação foi assinada localmente e não foi autenticada pela Apple. Se o macOS não conseguir verificar o programador, confirme a origem do ficheiro e consulte [as orientações da Apple](https://support.apple.com/pt-pt/102445).

## Escolher o idioma

Abra **Idioma** na barra de menus ou clique com o botão direito do rato no espectro e selecione o ícone do globo. A opção **Usar o idioma do sistema** seleciona o primeiro idioma compatível da lista de preferências do macOS. Se nenhum for compatível, a aplicação usa o inglês. Também pode escolher um dos 15 idiomas pelo nome na língua original. A alteração é imediata e mantém-se quando voltar a abrir a aplicação. O macOS determina o idioma dos pedidos de autorização do sistema.

## Controlos na secretária

| Controlo | Função |
| --- | --- |
| Clicar | Imobiliza ou retoma o espectro sem interromper a reprodução. |
| Arrastar | Move o widget. Ao soltá-lo, este permanece na área visível da secretária. |
| Bloquear a posição | Impede que o widget seja arrastado, mantendo os cliques ativos. |
| Deixar passar os cliques | Os cliques passam para a janela por baixo. Desative esta opção na barra de menus. |
| Sempre em primeiro plano | Desative esta opção para manter o espectro na secretária. |
| Centrar na parte inferior | Desbloqueie primeiro a posição para voltar à localização predefinida. |
| Ocultar o espectro | Interrompe a captura e oculta o widget. Escolha **Mostrar o espectro** na barra de menus para voltar a vê-lo. |

Escolha entre 12 gradientes e seis tamanhos de 70% a 200%. Pode mostrar ou ocultar os marcadores de picos e ajustar o ganho do espectro entre −12 e +24 dB sem alterar o volume de reprodução. Em ecrãs compatíveis, o espectro é atualizado até 120 vezes por segundo.

Escolha **Opacidade** na barra de menus ou no menu que aparece ao clicar com o botão direito do rato no espectro. Arraste o nivelador de 10% a 100% em intervalos de 1% para ver o resultado em tempo real. Também pode escolher diretamente 20%, 40%, 60%, 80% ou 100%. O valor predefinido é 100%. A aplicação guarda a última escolha.

Abra **Interpolação do espectro** na barra de menus ou com um clique do botão direito do rato no espectro. A opção predefinida é **Interpolação de alta precisão**. Também pode escolher **Interpolação linear** ou **Desativada**. A alteração é imediata e a aplicação guarda a sua escolha. Para tornar mais visíveis as variações dos graves, só interpola as barras cuja largura de banda é inferior à distância entre duas frequências consecutivas da FFT. As restantes barras e a duração da janela de análise mantêm-se inalteradas.

## Resolução de problemas

**O espectro não se mexe?** Verifique o estado da captura no topo do menu. Se estiver em pausa, selecione **Retomar a captura**. Abra **Permissões de áudio do sistema…**, autorize a gravação para o Oscilloscope e selecione **Restabelecer a ligação de áudio**. Volte a abrir a aplicação se o macOS o solicitar. Se necessário, restabeleça a ligação depois de mudar de dispositivo de áudio ou de reativar o Mac.

**Não encontra o widget ou não consegue clicar nele?** Na barra de menus, mostre o espectro, desative **Deixar passar os cliques** e **Bloquear a posição**, selecione **Centrar na parte inferior** e ative **Sempre em primeiro plano**.

## Compilação e testes

O repositório contém o código-fonte da aplicação e dos testes. Depois de instalar o Xcode, siga as instruções de compilação e testes na linha de comandos. Não é necessário um projeto do Xcode nem bibliotecas de terceiros.

<details>
<summary>Compilar a aplicação a partir do código fonte</summary>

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
<summary>Executar os testes</summary>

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

## Licença

O Oscilloscope é distribuído sob a licença [Apache License 2.0](../LICENSE).

> *A licença de código aberto aplica-se apenas ao software. Não abrange a música [«テトリス»](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn), que estava a tocar durante a gravação da demonstração acima. Apoie o seu autor, **柊マグネタイト**.*
