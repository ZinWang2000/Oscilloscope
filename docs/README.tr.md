<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <strong>Türkçe</strong> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope, macOS masaüstü için saydam ve çerçevesiz bir ses spektrumu görselleştiricisidir.</p>

[![160 renk geçişli çubuk “テトリス” ile hareket ederken tepe işaretleri yavaşça alçalıyor](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Demonun tamamını izle</strong></a> · <em>Kayıt sırasında <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">“テトリス”</a> çalıyordu · Yaklaşık 1 dk · Sessiz</em></p>

[**macOS için Oscilloscope 1.3’ü indirin**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Tüm sürümler](https://github.com/ZinWang2000/Oscilloscope/releases)

## Yükleme ve ilk kullanım

1. macOS 14.2 veya daha yeni bir sürümde DMG dosyasını açın. Aynı paket hem Apple çipli hem de Intel işlemcili Mac’lerde yerel olarak çalışır.
2. Eski bir sürüm açıksa önce ondan çıkın. Oscilloscope’u Uygulamalar klasörüne sürükleyin, disk görüntüsünü çıkarın ve uygulamayı Uygulamalar klasöründen açın.
3. macOS izin istediğinde sistem sesinin kaydedilmesine izin verin ve müzik çalın. Spektrum ekranın alt kısmında, dalga simgesi ise menü çubuğunda görünür. Dock’ta uygulama simgesi görünmez.

**Gizlilik** Uygulama, sistem sesini Mac’inizin belleğinde analiz eder. Mikrofonu kullanmaz, sesi dosyaya kaydetmez veya internete yüklemez. Ses yakalamayı duraklattığınızda, spektrumu gizlediğinizde, Mac’inizi uyku moduna geçirdiğinizde ya da uygulamadan çıktığınızda ses yakalama durur.

**İmza** Uygulama yerel olarak imzalanmıştır ve Apple’ın noter onayından geçmemiştir. macOS geliştiriciyi doğrulayamazsa indirme kaynağını kontrol edin ve [Apple’ın yönergelerini](https://support.apple.com/tr-tr/102445) inceleyin.

## Dil seçimi

Menü çubuğundan **Dil** menüsünü açın veya spektruma sağ tıklayıp dünya simgesini seçin. **Sistem dilini kullan** seçeneği, macOS’te tercih ettiğiniz diller arasından desteklenen ilk dili seçer. Hiçbiri desteklenmiyorsa İngilizce kullanılır. Dilerseniz kendi adlarıyla listelenen 15 dilden birini seçebilirsiniz. Değişiklik hemen uygulanır ve uygulamayı yeniden açtığınızda korunur. Sistem izin pencerelerinin dilini macOS belirler.

## Masaüstü denetimleri

| İşlem | İşlev |
| --- | --- |
| Tıklama | Ses çalmaya devam ederken spektrumu dondurur veya hareketi sürdürür. |
| Sürükleme | Aracı taşır. Bıraktığınızda araç masaüstünün görünen alanı içinde kalır. |
| Konumu kilitle | Sürüklemeyi engeller. Tıklama işlevleri kullanılabilir durumda kalır. |
| Tıklamaları alttaki pencereye ilet | Tıklamaları spektrumun altındaki pencereye gönderir. Bu özelliği menü çubuğundan kapatabilirsiniz. |
| Her zaman üstte | Spektrumu masaüstünde tutmak için bu seçeneği kapatın. |
| Alt ortaya taşı | Aracı ilk konumuna döndürür. Önce konum kilidini açın. |
| Spektrumu gizle | Ses yakalamayı durdurur ve aracı gizler. Geri getirmek için menü çubuğundan **Spektrumu göster** seçeneğini seçin. |

12 renk geçişi ve %70 ile %200 arasında altı boyut arasından seçim yapabilirsiniz. Tepe işaretlerini açıp kapatabilir, ses düzeyini değiştirmeden spektrum kazancını −12 ile +24 dB arasında ayarlayabilirsiniz. Uyumlu ekranlarda yenileme hızı saniyede 120 kareye ulaşabilir.

Menü çubuğundan veya spektruma sağ tıkladığınızda açılan menüden **Opaklık** seçeneğini seçin. Değişiklikleri anında görmek için kaydırıcıyı %10 ile %100 arasında %1’lik adımlarla hareket ettirin. Dilerseniz doğrudan %20, %40, %60, %80 veya %100 değerlerinden birini seçin. Varsayılan değer %100’dür. Uygulama son seçiminizi hatırlar.

Menü çubuğundan veya spektruma sağ tıklayarak **Spektrum enterpolasyonu** menüsünü açın. Varsayılan ayar **Yüksek hassasiyetli enterpolasyon** seçeneğidir. **Doğrusal enterpolasyon** veya **Kapalı** seçeneğini de tercih edebilirsiniz. Seçiminiz hemen etkinleşir ve kaydedilir. Baslardaki değişimleri daha görünür kılmak için yalnızca bant genişliği iki komşu FFT frekansı arasındaki farktan küçük olan çubuklara enterpolasyon uygulanır. Diğer çubuklar ve analiz penceresinin süresi değişmez.

## Sorun giderme

**Çubuklar hareket etmiyor mu?** Menünün en üstünde ses yakalama durumunu kontrol edin. Duraklatılmışsa **Ses yakalamayı sürdür** seçeneğini seçin. **Sistem sesi izinleri…** bölümünü açın, Oscilloscope’a kayıt izni verin ve **Sese yeniden bağlan** seçeneğini seçin. macOS isterse uygulamayı yeniden açın. Ses aygıtını değiştirdikten veya Mac’inizi uyandırdıktan sonra gerekirse sese yeniden bağlanın.

**Aracı bulamıyor veya tıklayamıyor musunuz?** Menü çubuğundan **Spektrumu göster** seçeneğini seçin. **Tıklamaları alttaki pencereye ilet** ve **Konumu kilitle** seçeneklerini kapatın. **Alt ortaya taşı** komutunu seçip **Her zaman üstte** seçeneğini açın.

## Derleme ve test

Bu depoda uygulamanın ve testlerin kaynak kodları bulunur. Xcode’u yükleyip komut satırında derleme ve test yönergelerini izleyin. Xcode projesi veya üçüncü taraf kitaplıkları gerekmez.

<details>
<summary>Uygulamayı kaynak koddan derleme</summary>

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
<summary>Testleri çalıştırma</summary>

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

## Lisans

Oscilloscope, [Apache License 2.0](../LICENSE) kapsamında dağıtılmaktadır.

> *Bu açık kaynak lisansı yalnızca yazılımı kapsar. Yukarıdaki demo kaydedilirken çalan [“テトリス”](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) adlı parça lisans kapsamı dışındadır. Lütfen parçanın bestecisi **柊マグネタイト** adlı sanatçıya destek olun.*
