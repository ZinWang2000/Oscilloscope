<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <strong>Русский</strong> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope — прозрачный визуализатор звукового спектра без рамки для рабочего стола macOS.</p>

[![160 градиентных столбцов движутся в такт «テトリス», а отметки пиков плавно опускаются](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Смотреть демо целиком</strong></a> · <em>Во время записи играла <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">«テトリス»</a> · Около минуты · Без звука</em></p>

[**Скачать Oscilloscope 1.3 для macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Все версии](https://github.com/ZinWang2000/Oscilloscope/releases)

## Установка и первый запуск

1. Откройте файл DMG на Mac с macOS 14.2 или новее. В одном образе есть нативные версии для компьютеров Mac с чипом Apple и процессором Intel.
2. Если запущена предыдущая версия, завершите её. Перетащите Oscilloscope в папку «Программы», извлеките образ диска и запустите приложение из этой папки.
3. Когда macOS запросит разрешение на запись системного звука, предоставьте его и включите музыку. Спектр появится внизу экрана, а значок в виде волны — в строке меню. В Dock значок не отображается.

**Конфиденциальность** Приложение анализирует системный звук в оперативной памяти Mac. Оно не использует микрофон, не сохраняет аудио и не передаёт его по сети. Захват прекращается, если приостановить его, скрыть спектр, перевести Mac в режим сна или завершить приложение.

**Подпись** Приложение подписано локально и не заверено Apple. Если macOS не удаётся проверить разработчика, убедитесь, что скачали приложение из надёжного источника, и прочтите [рекомендации Apple](https://support.apple.com/ru-ru/102445).

## Выбор языка

Откройте раздел **Язык** в строке меню или нажмите правой кнопкой мыши на спектр и выберите пункт со значком глобуса. В режиме **Как в системе** приложение выбирает первый поддерживаемый язык из списка предпочтительных языков macOS. Если совпадений нет, используется английский. Для ручного выбора найдите нужный язык среди 15 названий, каждое из которых написано на соответствующем языке. Изменения применяются сразу и сохраняются при следующем запуске. Язык системных запросов на предоставление доступа определяет macOS.

## Управление на рабочем столе

| Действие | Результат |
| --- | --- |
| Нажатие | Приостанавливает или возобновляет движение столбцов. Звук продолжает воспроизводиться. |
| Перетаскивание | Перемещает виджет. Когда вы отпускаете кнопку мыши, виджет остаётся в видимой области рабочего стола. |
| Закрепить положение | Запрещает перемещение, но сохраняет реакцию на нажатия. |
| Пропускать нажатия | Передаёт нажатия окну под виджетом. Отключить эту функцию можно в строке меню. |
| Поверх всех окон | Отключите эту функцию, чтобы оставить спектр на рабочем столе. |
| Переместить вниз по центру | Возвращает виджет на исходное место. Сначала снимите флажок «Закрепить положение». |
| Скрыть спектр | Останавливает захват и скрывает виджет. Чтобы вернуть его, выберите **Показать спектр** в строке меню. |

Доступны 12 градиентов и шесть вариантов масштаба от 70 % до 200 %. Можно включать и отключать метки пиков и менять усиление спектра от −12 до +24 дБ. Громкость воспроизведения при этом остаётся прежней. На совместимых экранах частота обновления достигает 120 кадров в секунду.

Выберите **Непрозрачность** в строке меню или в меню, которое открывается по щелчку правой кнопкой мыши на спектре. Перемещайте ползунок от 10 % до 100 % с шагом 1 %, чтобы сразу видеть результат. Также можно выбрать 20 %, 40 %, 60 %, 80 % или 100 %. По умолчанию установлено 100 %. Приложение запоминает последнее значение.

Откройте меню **Интерполяция спектра** в строке меню или щёлкните правой кнопкой мыши по спектру и выберите этот пункт. По умолчанию включена **Высокоточная интерполяция**. Также доступны варианты «**Линейная интерполяция**» и «**Выкл.**». Приложение сразу применяет и сохраняет ваш выбор. Чтобы изменения баса были заметнее, интерполяция применяется только к столбцам, у которых ширина полосы меньше шага частот БПФ. Остальные столбцы и длительность окна анализа не меняются.

## Устранение неполадок

**Столбцы не двигаются?** Проверьте состояние захвата в верхней части меню. Если захват приостановлен, выберите **Возобновить захват**. Откройте **Доступ к системному звуку…**, разрешите Oscilloscope записывать звук и выберите **Подключить звук заново**. Если macOS попросит перезапустить приложение, сделайте это. После смены аудиоустройства или выхода Mac из режима сна при необходимости подключите звук заново.

**Виджет пропал или не реагирует на нажатия?** В строке меню выберите **Показать спектр**, снимите флажки **Пропускать нажатия** и **Закрепить положение**, выберите **Переместить вниз по центру** и включите **Поверх всех окон**.

## Сборка и тестирование

В репозитории есть исходный код приложения и тестов. Установите Xcode и следуйте инструкции по сборке и тестированию в командной строке. Файл проекта Xcode и сторонние библиотеки не требуются.

<details>
<summary>Сборка приложения из исходного кода</summary>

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
<summary>Запуск тестов</summary>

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

## Лицензия

Oscilloscope распространяется на условиях лицензии [Apache License 2.0](../LICENSE).

> *Открытая лицензия распространяется только на программу. Она не охватывает композицию [«テトリス»](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn), которая звучала во время записи деморолика выше. Поддержите автора композиции **柊マグネタイト**.*
