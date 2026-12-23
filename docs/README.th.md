<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <strong>ไทย</strong> · <a href="README.vi.md">Tiếng Việt</a>
</p>

<p align="center">Oscilloscope เป็นวิดเจ็ตแสดงสเปกตรัมเสียงแบบโปร่งใสไร้กรอบบนเดสก์ท็อป macOS</p>

[![แถบไล่สี 160 แถบเคลื่อนไหวตามเพลง “テトリス” ขณะที่ขีดแสดงค่าสูงสุดค่อย ๆ ลดระดับลง](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ ดูวิดีโอสาธิตฉบับเต็ม</strong></a> · <em>บันทึกขณะเล่นเพลง <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">“テトリス”</a> · ประมาณ 1 นาที · ไม่มีเสียง</em></p>

[**ดาวน์โหลด Oscilloscope 1.3 สำหรับ macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [ดูทุกรุ่น](https://github.com/ZinWang2000/Oscilloscope/releases)

## การติดตั้งและเริ่มใช้งาน

1. เปิดไฟล์ DMG บน macOS 14.2 ขึ้นไป ไฟล์เดียวกันนี้ทำงานได้โดยตรงทั้งบน Mac ที่ใช้ Apple Silicon และ Mac ที่ใช้ชิป Intel
2. ลาก Oscilloscope ไปยังโฟลเดอร์แอปพลิเคชัน แล้วนำดิสก์อิมเมจออก หากเปิดแอปรุ่นเก่าอยู่ ให้ออกจากรุ่นนั้นก่อนเปิดรุ่นใหม่จากโฟลเดอร์แอปพลิเคชัน
3. เมื่อระบบขอสิทธิ์ ให้อนุญาตการบันทึกเสียงของระบบแล้วลองเปิดเพลง สเปกตรัมจะปรากฏใกล้ขอบล่างของหน้าจอ และไอคอนรูปคลื่นจะปรากฏบนแถบเมนู แอปจะไม่แสดงไอคอนใน Dock

**ความเป็นส่วนตัว** แอปวิเคราะห์เสียงของระบบในหน่วยความจำของ Mac เท่านั้น ไม่ใช้ไมโครโฟน ไม่จัดเก็บหรืออัปโหลดเสียง แอปจะหยุดรับเสียงเมื่อคุณหยุดชั่วคราว ซ่อนสเปกตรัม พักเครื่อง Mac หรือออกจากแอป

**การลงนาม** แอปนี้ลงนามในเครื่องและยังไม่ผ่านการรับรองจาก Apple หาก macOS ไม่สามารถยืนยันตัวตนของนักพัฒนาได้ ให้ตรวจสอบแหล่งดาวน์โหลดและอ่าน [คำแนะนำของ Apple](https://support.apple.com/th-th/102445)

## เลือกภาษา

เปิดเมนู **ภาษา** จากไอคอนรูปคลื่นบนแถบเมนู หรือคลิกขวาที่สเปกตรัมแล้วเลือกไอคอนลูกโลก เมื่อเลือก **ใช้ภาษาตามระบบ** แอปจะใช้ภาษาแรกที่รองรับตามลำดับภาษาที่คุณตั้งไว้ใน macOS หากไม่มีภาษาที่รองรับ แอปจะใช้ภาษาอังกฤษ คุณสามารถเลือกได้จาก 15 ภาษา โดยแต่ละภาษาจะแสดงชื่อเป็นภาษานั้น การเปลี่ยนภาษามีผลทันทีและแอปจะจดจำตัวเลือกไว้เมื่อเปิดครั้งถัดไป ส่วนภาษาของหน้าต่างขอสิทธิ์จะขึ้นอยู่กับ macOS

## การควบคุมบนเดสก์ท็อป

| การควบคุม | ผลที่ได้ |
| --- | --- |
| คลิก | หยุดภาพสเปกตรัมชั่วคราวหรือให้ขยับต่อโดยไม่ขัดจังหวะการเล่นเสียง |
| ลาก | ย้ายวิดเจ็ต เมื่อปล่อยเมาส์ วิดเจ็ตจะอยู่ในขอบเขตเดสก์ท็อปที่มองเห็นได้ |
| ล็อกตำแหน่ง | ป้องกันการลากเพื่อย้ายตำแหน่ง แต่ยังคลิกได้ตามปกติ |
| คลิกทะลุ | ส่งการคลิกไปยังหน้าต่างด้านหลัง ปิดตัวเลือกนี้ได้จากแถบเมนู |
| อยู่ด้านหน้าสุดเสมอ | ปิดเพื่อให้สเปกตรัมอยู่บนเดสก์ท็อป |
| ย้ายไปกึ่งกลางด้านล่าง | ปลดล็อกตำแหน่งก่อนเลือกคำสั่งนี้เพื่อกลับไปยังตำแหน่งเริ่มต้น |
| ซ่อนสเปกตรัม | หยุดรับเสียงและซ่อนวิดเจ็ต เลือก **แสดงสเปกตรัม** บนแถบเมนูเพื่อให้วิดเจ็ตกลับมา |

เลือกชุดสีไล่ระดับได้ 12 แบบและขนาดการแสดงผล 6 ระดับตั้งแต่ 70% ถึง 200% คุณสามารถเปิดหรือปิดขีดแสดงค่าสูงสุด หรือปรับอัตราขยายสเปกตรัมได้ตั้งแต่ −12 ถึง +24 dB โดยไม่เปลี่ยนระดับเสียงที่เล่น บนหน้าจอที่รองรับ แอปจะแสดงผลได้สูงสุด 120 FPS

เลือก **ความทึบ** จากแถบเมนูหรือจากเมนูที่ปรากฏเมื่อคลิกขวาที่สเปกตรัม ลากแถบเลื่อนเพื่อปรับค่าจาก 10% ถึง 100% ทีละ 1% และดูผลได้ทันที หรือเลือกค่าที่ตั้งไว้ล่วงหน้าได้ที่ 20%, 40%, 60%, 80% หรือ 100% ค่าเริ่มต้นคือ 100% แอปจะจำค่าที่เลือกล่าสุดไว้เมื่อเปิดครั้งถัดไป

เปิด **การประมาณค่าในช่วงของสเปกตรัม** จากแถบเมนูหรือคลิกขวาที่สเปกตรัมแล้วเลือกเมนูนี้ ค่าเริ่มต้นคือ **ประมาณค่าในช่วงแบบความแม่นยำสูง** คุณเลือก **ประมาณค่าในช่วงเชิงเส้น** หรือ **ปิด** ได้ การเปลี่ยนแปลงมีผลทันทีและแอปจะจำตัวเลือกไว้ แอปจะประมาณค่าเฉพาะแท่งที่ครอบคลุมช่วงความถี่แคบกว่าระยะห่างระหว่างจุดความถี่ที่ติดกันของ FFT เพื่อให้เห็นการเปลี่ยนแปลงของเสียงเบสชัดขึ้น แท่งอื่น ๆ และความยาวของช่วงเวลาที่ใช้วิเคราะห์จะยังคงเดิม

## การแก้ไขปัญหา

**สเปกตรัมไม่ขยับใช่ไหม?** ตรวจสอบสถานะการรับเสียงที่ด้านบนของเมนู หากหยุดไว้ชั่วคราว ให้เลือก **รับเสียงต่อ** เปิด **สิทธิ์บันทึกเสียงของระบบ…** แล้วอนุญาตให้ Oscilloscope บันทึกเสียง จากนั้นเลือก **เชื่อมต่อเสียงอีกครั้ง** หาก macOS ขอให้ปิดแล้วเปิดแอปใหม่ ให้ทำตามคำแนะนำ หากสเปกตรัมไม่ขยับหลังจากเปลี่ยนอุปกรณ์เสียงหรือปลุก Mac ให้ลองเชื่อมต่อเสียงอีกครั้ง

**หาวิดเจ็ตไม่พบหรือคลิกไม่ได้ใช่ไหม?** ใช้แถบเมนูเพื่อแสดงสเปกตรัม ปิด **คลิกทะลุ** และ **ล็อกตำแหน่ง** เลือก **ย้ายไปกึ่งกลางด้านล่าง** แล้วเปิด **อยู่ด้านหน้าสุดเสมอ**

## การสร้างและทดสอบแอป

คลังนี้มีซอร์สโค้ดของแอปและชุดทดสอบ เมื่อติดตั้ง Xcode แล้ว ให้ทำตามวิธีสร้างและทดสอบแอปผ่านบรรทัดคำสั่ง โดยไม่ต้องใช้ไฟล์โปรเจกต์ Xcode หรือไลบรารีของบุคคลที่สาม

<details>
<summary>สร้างแอปจากซอร์สโค้ด</summary>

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
<summary>เรียกใช้การทดสอบ</summary>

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

## สัญญาอนุญาต

Oscilloscope เผยแพร่ภายใต้สัญญาอนุญาต [Apache License 2.0](../LICENSE)

> *สัญญาอนุญาตโอเพนซอร์สนี้ใช้กับซอฟต์แวร์นี้เท่านั้น ไม่ครอบคลุมเพลง [“テトリス”](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) ที่ใช้ในวิดีโอสาธิตด้านบน ขอเชิญทุกคนร่วมสนับสนุน **柊マグネタイト** ผู้สร้างสรรค์เพลงนี้*
