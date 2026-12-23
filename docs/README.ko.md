<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <strong>한국어</strong> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope는 테두리 없이 투명한 macOS 데스크탑용 오디오 스펙트럼 위젯입니다.</p>

[![「テトリス」에 맞춰 오르내리는 그라데이션 막대 160개와 천천히 내려오는 피크 표시선](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ 전체 데모 보기</strong></a> · <em>녹화 당시 재생 곡 <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">「テトリス」</a> · 약 1분 · 소리 없음</em></p>

[**macOS용 Oscilloscope 1.3 다운로드**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [모든 릴리스](https://github.com/ZinWang2000/Oscilloscope/releases)

## 설치 및 시작하기

1. macOS 14.2 이상에서 DMG 파일을 엽니다. 같은 앱이 Apple Silicon 탑재 Mac과 Intel 기반 Mac에서 모두 네이티브로 실행됩니다.
2. Oscilloscope를 응용 프로그램 폴더로 드래그한 다음 디스크 이미지를 추출합니다. 실행 중인 이전 버전을 종료하고 응용 프로그램 폴더에서 새 버전을 엽니다.
3. 권한 요청이 나타나면 시스템 오디오 녹음을 허용하고 음악을 재생합니다. 화면 하단에는 스펙트럼이, 메뉴 막대에는 파형 아이콘이 나타납니다. Dock에는 아이콘이 표시되지 않습니다.

**개인정보 보호** 앱은 Mac의 메모리에서만 시스템 오디오를 분석합니다. 마이크를 사용하지 않으며 오디오를 저장하거나 업로드하지 않습니다. 캡처를 일시 정지하거나 스펙트럼을 가리거나 Mac을 잠자기 상태로 전환하거나 앱을 종료하면 캡처가 중단됩니다.

**서명** 이 앱은 로컬에서 서명되었으며 Apple의 공증을 받지 않았습니다. macOS에서 개발자를 확인할 수 없다고 표시되면 다운로드 출처를 확인하고 [Apple의 안내](https://support.apple.com/ko-kr/102445)를 참고하세요.

## 언어 선택하기

메뉴 막대의 파형 아이콘을 클릭한 다음 **언어** 메뉴를 엽니다. 스펙트럼을 오른쪽 클릭한 다음 지구본 아이콘을 선택해도 됩니다. **시스템 설정 따르기**를 선택하면 macOS의 선호하는 언어 목록에서 앱이 지원하는 첫 번째 언어를 사용합니다. 지원하는 언어가 없으면 영어로 표시합니다. 직접 선택하려면 각 언어의 이름으로 표시된 15개 언어 중 하나를 고르세요. 변경 사항은 즉시 적용되며 앱을 다시 열어도 유지됩니다. 시스템 권한 요청 창의 언어는 macOS에서 결정합니다.

## 데스크탑에서 사용하기

| 조작 | 동작 |
| --- | --- |
| 클릭 | 오디오 재생은 그대로 두고 스펙트럼만 일시 정지하거나 다시 표시합니다. |
| 드래그 | 위젯을 이동합니다. 놓으면 데스크탑의 보이는 영역 안에 자리를 잡습니다. |
| 위치 고정 | 드래그로 이동할 수 없게 합니다. 클릭은 계속 사용할 수 있습니다. |
| 클릭 통과 | 클릭을 아래쪽 윈도우로 전달합니다. 메뉴 막대에서 끌 수 있습니다. |
| 항상 맨 앞에 표시 | 끄면 스펙트럼이 데스크탑에 표시됩니다. |
| 화면 하단 중앙으로 이동 | 위치 고정을 해제한 후 선택하면 기본 위치로 돌아갑니다. |
| 스펙트럼 가리기 | 캡처를 중단하고 위젯을 가립니다. 메뉴 막대에서 **스펙트럼 보기**를 선택하면 다시 나타납니다. |

그라디언트 12종과 70%부터 200%까지 6단계의 표시 크기 중에서 선택할 수 있습니다. 피크 표시선을 켜거나 끌 수 있고, 재생 음량을 바꾸지 않고도 스펙트럼 게인을 −12~+24 dB 범위에서 조절할 수 있습니다. 지원되는 디스플레이에서는 최대 120 FPS로 표시합니다.

메뉴 막대에서 **불투명도**를 선택하거나 스펙트럼을 마우스 오른쪽 버튼으로 클릭해 같은 항목을 선택하세요. 슬라이더로 10%부터 100%까지 1% 단위로 조절하면서 결과를 실시간으로 확인할 수 있습니다. 20%, 40%, 60%, 80%, 100% 중 하나를 바로 선택해도 됩니다. 기본값은 100%이며 앱을 다시 열어도 마지막 설정이 유지됩니다.

메뉴 막대에서 **스펙트럼 보간**을 열거나 스펙트럼을 마우스 오른쪽 버튼으로 클릭해 같은 항목을 선택하세요. 기본값은 **고정밀 보간**이며 **선형 보간**이나 **끔**으로 바꿀 수 있습니다. 설정은 즉시 적용되고 자동으로 저장됩니다. 저음의 변화를 더 쉽게 볼 수 있도록 주파수 대역폭이 FFT의 주파수 간격보다 좁은 막대에만 보간을 적용합니다. 다른 막대의 표시와 분석 구간의 길이는 그대로 유지됩니다.

## 문제 해결

**스펙트럼이 움직이지 않나요?** 메뉴 상단에서 캡처 상태를 확인하세요. 일시 정지 상태라면 **오디오 캡처 재개**를 선택하세요. **시스템 오디오 녹음 권한…** 메뉴를 열어 Oscilloscope에 녹음 권한을 허용한 다음 **오디오 다시 연결**을 선택하세요. macOS에서 요청하면 앱을 다시 여세요. 오디오 기기를 바꾸거나 Mac을 잠자기에서 깨운 후 반응이 없을 때도 오디오를 다시 연결해 보세요.

**위젯이 보이지 않거나 클릭할 수 없나요?** 메뉴 막대에서 스펙트럼을 표시하고 ‘클릭 통과’와 ‘위치 고정’을 끄세요. ‘화면 하단 중앙으로 이동’을 선택한 다음 **항상 맨 앞에 표시**를 켜세요.

## 빌드 및 테스트

이 저장소에는 앱과 테스트 소스 코드가 들어 있습니다. Xcode를 설치한 후 명령줄에서 빌드하고 테스트하는 방법을 참고하세요. Xcode 프로젝트나 타사 라이브러리는 필요하지 않습니다.

<details>
<summary>소스에서 앱 빌드하기</summary>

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
<summary>테스트 실행하기</summary>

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

## 라이선스

Oscilloscope는 [Apache License 2.0](../LICENSE)에 따라 배포됩니다.

> *이 오픈 소스 라이선스는 이 소프트웨어에만 적용되며, 위 데모 영상에 사용된 곡 [「テトリス」](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn)에는 적용되지 않습니다. 이 곡을 만든 **柊マグネタイト** 님을 응원해 주세요.*
