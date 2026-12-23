<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <strong>Bahasa Indonesia</strong> · <a href="README.th.md">ไทย</a> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope adalah widget spektrum audio transparan tanpa bingkai untuk desktop macOS.</p>

[![160 batang bergradasi bergerak mengikuti “テトリス” sementara penanda puncak turun perlahan](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Tonton demo lengkap</strong></a> · <em>Direkam saat <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">“テトリス”</a> diputar · Sekitar 1 menit · Tanpa suara</em></p>

[**Unduh Oscilloscope 1.3 untuk macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Semua rilis](https://github.com/ZinWang2000/Oscilloscope/releases)

## Instalasi dan penggunaan pertama

1. Buka berkas DMG di macOS 14.2 atau yang lebih baru. Satu paket ini berjalan secara native di Mac dengan Apple silicon maupun prosesor Intel.
2. Tutup versi lama jika masih berjalan. Seret Oscilloscope ke folder Aplikasi, keluarkan citra disk, lalu buka Oscilloscope dari folder Aplikasi.
3. Saat diminta, izinkan perekaman audio sistem, lalu putar musik. Spektrum akan muncul di bagian bawah layar dan ikon gelombang di bar menu. Tidak ada ikon aplikasi di Dock.

**Privasi** Aplikasi menganalisis audio sistem di memori Mac Anda. Aplikasi ini tidak menggunakan mikrofon, menyimpan audio, atau mengunggahnya. Penangkapan audio berhenti saat Anda menjedakannya, menyembunyikan spektrum, mengalihkan Mac ke mode tidur, atau keluar dari aplikasi.

**Tanda tangan** Aplikasi ini ditandatangani secara lokal dan belum melalui proses notarisasi Apple. Jika macOS tidak dapat memverifikasi pengembang, periksa sumber unduhan dan baca [panduan Apple](https://support.apple.com/id-id/102445).

## Memilih bahasa

Buka **Bahasa** dari bar menu atau klik kanan pada spektrum dan pilih ikon bola dunia. Opsi **Ikuti bahasa sistem** memilih bahasa pertama yang didukung dalam daftar bahasa pilihan Anda di macOS. Jika tidak ada yang didukung, aplikasi menggunakan bahasa Inggris. Anda juga dapat memilih salah satu dari 15 bahasa yang tercantum dengan nama aslinya. Perubahan langsung berlaku dan tetap tersimpan saat aplikasi dibuka kembali. macOS menentukan bahasa dialog izin sistem.

## Kontrol desktop

| Kontrol | Fungsi |
| --- | --- |
| Klik | Membekukan atau melanjutkan gerakan spektrum tanpa menghentikan pemutaran audio. |
| Seret | Memindahkan widget. Saat dilepas, widget tetap berada di area desktop yang terlihat. |
| Kunci posisi | Mencegah widget diseret tanpa menonaktifkan fungsi klik. |
| Teruskan klik | Meneruskan klik ke jendela di bawahnya. Matikan fitur ini dari bar menu. |
| Selalu di depan | Matikan agar spektrum tetap berada di desktop. |
| Pindahkan ke tengah bawah | Mengembalikan widget ke posisi awal. Buka kunci posisi terlebih dahulu. |
| Sembunyikan spektrum | Menghentikan penangkapan audio dan menyembunyikan widget. Pilih **Tampilkan spektrum** dari bar menu untuk memunculkannya kembali. |

Tersedia 12 gradasi warna dan enam ukuran dari 70% hingga 200%. Anda dapat menyalakan atau mematikan penanda puncak serta mengatur penguatan spektrum dari −12 hingga +24 dB tanpa mengubah volume pemutaran. Pada layar yang kompatibel, laju bingkai bisa mencapai 120 FPS.

Pilih **Opasitas** dari bar menu atau klik kanan pada spektrum untuk membuka opsi ini. Gunakan penggeser untuk mengatur opasitas dari 10% hingga 100% dengan interval 1%. Hasilnya langsung terlihat. Anda juga dapat memilih 20%, 40%, 60%, 80%, atau 100%. Nilai awalnya 100%. Aplikasi mengingat pilihan terakhir Anda.

Buka **Interpolasi spektrum** dari bar menu atau klik kanan pada spektrum lalu pilih opsi ini. Secara default, aplikasi menggunakan **Interpolasi presisi tinggi**. Anda juga dapat memilih **Interpolasi linear** atau **Nonaktif**. Pilihan langsung berlaku dan tersimpan otomatis. Agar perubahan pada frekuensi rendah lebih mudah terlihat, aplikasi hanya menginterpolasi batang yang rentang frekuensinya lebih sempit daripada jarak antara dua titik frekuensi FFT yang bersebelahan. Tampilan batang lain dan durasi jendela analisis tetap sama.

## Pemecahan masalah

**Batang tidak bergerak?** Periksa status penangkapan audio di bagian atas menu. Jika dijeda, pilih **Lanjutkan penangkapan audio**. Buka **Izin audio sistem…**, izinkan Oscilloscope merekam audio, lalu pilih **Sambungkan ulang audio**. Buka kembali aplikasi jika diminta oleh macOS. Jika perlu, sambungkan ulang audio setelah berganti perangkat audio atau membangunkan Mac dari mode tidur.

**Widget tidak terlihat atau tidak bisa diklik?** Pilih **Tampilkan spektrum** dari bar menu. Matikan **Teruskan klik** dan **Kunci posisi**, pilih **Pindahkan ke tengah bawah**, lalu aktifkan **Selalu di depan**.

## Kompilasi dan pengujian

Repositori ini berisi kode sumber aplikasi dan pengujiannya. Instal Xcode, lalu ikuti petunjuk kompilasi dan pengujian melalui baris perintah. Anda tidak memerlukan berkas proyek Xcode atau pustaka pihak ketiga.

<details>
<summary>Kompilasi aplikasi dari kode sumber</summary>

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
<summary>Jalankan pengujian</summary>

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

## Lisensi

Oscilloscope menggunakan lisensi [Apache License 2.0](../LICENSE).

> *Lisensi sumber terbuka ini hanya berlaku untuk perangkat lunak ini dan tidak mencakup lagu [“テトリス”](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) yang digunakan dalam video demo di atas. Mari dukung pencipta lagu ini, **柊マグネタイト**!*
