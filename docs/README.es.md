<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <strong>Español</strong><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope es un visualizador de espectro de audio transparente y sin bordes para el escritorio de macOS.</p>

[![160 barras en degradado se mueven al ritmo de «テトリス» mientras los marcadores de pico bajan lentamente](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Ver la demostración completa</strong></a> · <em>Grabada mientras sonaba <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">«テトリス»</a> · 1 min aprox. · Sin audio</em></p>

[**Descargar Oscilloscope 1.3 para macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Todas las versiones](https://github.com/ZinWang2000/Oscilloscope/releases)

## Instalación y primeros pasos

1. Abre el archivo DMG en macOS 14.2 o posterior. La misma descarga funciona de forma nativa en los Mac con chip de Apple y en los Mac con procesador Intel.
2. Cierra cualquier versión anterior que esté abierta. Arrastra Oscilloscope a la carpeta Aplicaciones, expulsa la imagen de disco y abre la app desde esa carpeta.
3. Cuando macOS te lo pida, permite la grabación del audio del sistema y pon música. El espectro aparece en la parte inferior de la pantalla y el icono de onda en la barra de menús. La app no tiene icono en el Dock.

**Privacidad** La app analiza el audio del sistema en la memoria del Mac. No usa el micrófono y tampoco guarda ni transmite el audio. La captura se detiene al pausarla, ocultar el espectro, poner el Mac en reposo o salir de la app.

**Firma** La app está firmada localmente y no ha pasado por el proceso de certificación de Apple. Si macOS no puede verificar al desarrollador, comprueba la procedencia del archivo y consulta [las recomendaciones de Apple](https://support.apple.com/es-es/102445).

## Elegir el idioma

Abre **Idioma** desde la barra de menús o haz clic con el botón derecho en el espectro y elige el icono del globo terráqueo. La opción **Usar el idioma del sistema** selecciona el primer idioma compatible de tu lista de preferencias de macOS. Si ninguno es compatible, se usa el inglés. También puedes elegir uno de los 15 idiomas por su nombre en la lengua original. El cambio es inmediato y se conserva al volver a abrir la app. macOS determina el idioma de las solicitudes de permisos del sistema.

## Controles del escritorio

| Control | Función |
| --- | --- |
| Clic | Congela o reanuda el espectro sin interrumpir la reproducción. |
| Arrastrar | Mueve el widget. Al soltarlo, se mantiene en la zona visible del escritorio. |
| Bloquear la posición | Impide arrastrar el widget, pero permite hacer clic en él. |
| Dejar pasar los clics | Envía los clics a la ventana de debajo. Desactiva esta opción desde la barra de menús. |
| Siempre en primer plano | Desactiva esta opción para mantener el espectro en el escritorio. |
| Centrar en la parte inferior | Desbloquea primero la posición para volver a la ubicación predeterminada. |
| Ocultar el espectro | Detiene la captura y oculta el widget. Elige **Mostrar el espectro** en la barra de menús para recuperarlo. |

Elige entre 12 degradados y seis tamaños del 70 % al 200 %. Puedes mostrar u ocultar los marcadores de picos y ajustar la ganancia del espectro de −12 a +24 dB sin cambiar el volumen de reproducción. En pantallas compatibles, el espectro se actualiza hasta 120 veces por segundo.

Elige **Opacidad** en la barra de menús o haz clic con el botón derecho en el espectro y selecciona esa opción. Mueve el regulador del 10 % al 100 % en pasos del 1 % para ver los cambios al instante. También puedes elegir directamente el 20 %, 40 %, 60 %, 80 % o 100 %. El valor inicial es del 100 %. La app recuerda tu última selección.

Abre **Interpolación del espectro** desde la barra de menús o con un clic derecho en el espectro. La opción predeterminada es **Interpolación de alta precisión**. También puedes elegir **Interpolación lineal** o **Desactivada**. La app aplica y guarda tu elección al instante. Para que distingas mejor las variaciones de los graves, solo interpola las barras cuyo ancho de banda es menor que la separación entre dos frecuencias consecutivas de la FFT. Las demás barras y la duración de la ventana de análisis se mantienen sin cambios.

## Solución de problemas

**¿No se mueve el espectro?** Comprueba el estado de la captura en la parte superior del menú. Si está en pausa, elige **Reanudar la captura**. Abre **Permisos de audio del sistema…**, permite la grabación para Oscilloscope y selecciona **Reconectar el audio**. Vuelve a abrir la app si macOS te lo pide. Si es necesario, vuelve a conectar el audio después de cambiar de dispositivo o de activar el Mac tras un periodo de reposo.

**¿No encuentras el widget o no puedes hacer clic en él?** Desde la barra de menús, muestra el espectro, desactiva **Dejar pasar los clics** y **Bloquear la posición**, selecciona **Centrar en la parte inferior** y activa **Siempre en primer plano**.

## Compilación y pruebas

El repositorio contiene el código fuente de la app y de las pruebas. Una vez instalado Xcode, sigue las instrucciones de compilación y pruebas desde la línea de comandos. No necesitas un proyecto de Xcode ni bibliotecas de terceros.

<details>
<summary>Compilar la aplicación desde el código fuente</summary>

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
<summary>Ejecutar las pruebas</summary>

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

## Licencia

Oscilloscope se distribuye bajo la licencia [Apache License 2.0](../LICENSE).

> *La licencia de código abierto solo se aplica al software. No cubre la canción [«テトリス»](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn), que sonaba al grabar la demostración anterior. Apoya a su autor, **柊マグネタイト**.*
