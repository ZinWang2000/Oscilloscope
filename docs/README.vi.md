<h1 align="center">Oscilloscope</h1>

<p align="center">
  <a href="../README.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.en.md">English</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.es.md">Español</a><br>
  <a href="README.pt.md">Português</a> · <a href="README.it.md">Italiano</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.th.md">ไทย</a> · <strong>Tiếng Việt</strong>
</p>

<p align="center">Oscilloscope là tiện ích trong suốt, không viền, hiển thị phổ âm thanh trên màn hình nền macOS.</p>

[![160 cột chuyển màu nhấp nhô theo “テトリス” trong khi các vạch đánh dấu đỉnh từ từ hạ xuống](spectrum-demo.png)](demo.md)

<p align="center"><a href="demo.md"><strong>▶ Xem toàn bộ video</strong></a> · <em>Quay khi đang phát <a href="https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn">“テトリス”</a> · Khoảng 1 phút · Không có âm thanh</em></p>

[**Tải Oscilloscope 1.3 cho macOS**](https://github.com/ZinWang2000/Oscilloscope/releases/download/v1.3/Oscilloscope-1.3-Universal.dmg) · [Tất cả phiên bản](https://github.com/ZinWang2000/Oscilloscope/releases)

## Cài đặt và bắt đầu

1. Mở tệp DMG trên macOS 14.2 trở lên. Cùng một bản cài đặt chạy trực tiếp trên cả máy Mac dùng chip Apple và máy Mac dùng bộ xử lý Intel.
2. Kéo Oscilloscope vào thư mục Ứng dụng, đẩy ảnh đĩa ra rồi mở ứng dụng từ thư mục Ứng dụng. Nếu phiên bản cũ đang chạy, hãy thoát phiên bản đó trước.
3. Khi được hỏi, hãy cho phép ghi âm thanh hệ thống rồi phát nhạc. Phổ âm thanh sẽ hiện ở gần cạnh dưới màn hình và biểu tượng dạng sóng sẽ xuất hiện trên thanh menu. Ứng dụng không có biểu tượng trên Dock.

**Quyền riêng tư** Ứng dụng chỉ phân tích âm thanh hệ thống trong bộ nhớ của máy Mac. Ứng dụng không dùng micrô, không lưu hay tải âm thanh lên mạng. Quá trình thu âm thanh dừng khi bạn tạm dừng, ẩn phổ, đưa máy Mac vào chế độ ngủ hoặc thoát ứng dụng.

**Chữ ký** Ứng dụng được ký cục bộ và chưa được Apple công chứng. Nếu macOS không thể xác minh nhà phát triển, hãy kiểm tra nguồn tải và đọc [hướng dẫn của Apple](https://support.apple.com/vi-vn/102445).

## Chọn ngôn ngữ

Mở mục **Ngôn ngữ** từ biểu tượng dạng sóng trên thanh menu hoặc bấm chuột phải vào phổ rồi chọn biểu tượng quả địa cầu. Với tùy chọn **Theo hệ thống**, ứng dụng sẽ dùng ngôn ngữ được hỗ trợ đầu tiên trong danh sách ưu tiên của macOS. Nếu không có ngôn ngữ phù hợp, ứng dụng sẽ dùng tiếng Anh. Bạn cũng có thể chọn một trong 15 ngôn ngữ theo tên bản ngữ. Thay đổi có hiệu lực ngay và được giữ lại cho những lần mở sau. macOS quyết định ngôn ngữ của hộp thoại yêu cầu cấp quyền.

## Thao tác trên màn hình nền

| Thao tác | Tác dụng |
| --- | --- |
| Bấm | Dừng hình hoặc tiếp tục hiển thị phổ trong khi âm thanh vẫn phát. |
| Kéo | Di chuyển tiện ích. Khi bạn thả chuột, tiện ích sẽ nằm trong phần màn hình nền nhìn thấy được. |
| Khóa vị trí | Ngăn thao tác kéo nhưng vẫn cho phép bấm. |
| Cho phép bấm xuyên qua | Chuyển cú bấm đến cửa sổ bên dưới. Bạn có thể tắt tùy chọn này trên thanh menu. |
| Luôn ở trên cùng | Tắt để giữ phổ trên màn hình nền. |
| Di chuyển đến giữa cạnh dưới | Mở khóa vị trí trước khi chọn mục này để đưa tiện ích về vị trí mặc định. |
| Ẩn phổ âm thanh | Dừng thu âm thanh và ẩn tiện ích. Chọn **Hiện phổ âm thanh** trên thanh menu để hiện lại. |

Bạn có thể chọn một trong 12 bảng màu chuyển sắc và 6 kích thước từ 70% đến 200%. Bật hoặc tắt vạch đỉnh và điều chỉnh độ khuếch đại phổ từ −12 đến +24 dB mà không làm thay đổi âm lượng phát. Tốc độ hiển thị có thể đạt 120 FPS trên màn hình tương thích.

Chọn **Độ mờ đục** trên thanh menu hoặc trong menu hiện ra khi bạn bấm chuột phải vào phổ. Kéo thanh trượt từ 10% đến 100% theo từng bước 1% để xem ngay kết quả. Bạn cũng có thể chọn nhanh 20%, 40%, 60%, 80% hoặc 100%. Giá trị mặc định là 100%. Ứng dụng ghi nhớ lựa chọn gần nhất khi bạn mở lại.

Mở **Nội suy phổ** từ thanh menu hoặc bấm chuột phải vào phổ rồi chọn mục này. Mặc định, ứng dụng dùng **Nội suy độ chính xác cao**. Bạn cũng có thể chọn **Nội suy tuyến tính** hoặc **Tắt**. Lựa chọn có hiệu lực ngay và được lưu cho lần mở sau. Để bạn dễ thấy sự thay đổi của âm trầm, ứng dụng chỉ nội suy các cột có dải tần hẹp hơn khoảng cách giữa hai điểm tần số FFT liền kề. Các cột khác và độ dài cửa sổ phân tích vẫn giữ nguyên.

## Khắc phục sự cố

**Phổ không chuyển động?** Kiểm tra trạng thái thu âm thanh ở đầu menu. Nếu đã tạm dừng, hãy chọn **Tiếp tục thu âm thanh**. Mở **Quyền ghi âm thanh hệ thống…**, cấp quyền ghi âm cho Oscilloscope rồi chọn **Kết nối lại âm thanh**. Mở lại ứng dụng nếu macOS yêu cầu. Nếu cần, hãy kết nối lại sau khi đổi thiết bị âm thanh hoặc đánh thức máy Mac.

**Không tìm thấy hoặc không bấm được vào tiện ích?** Trên thanh menu, hãy cho hiện phổ, tắt **Cho phép bấm xuyên qua** và **Khóa vị trí**, chọn **Di chuyển đến giữa cạnh dưới** rồi bật **Luôn ở trên cùng**.

## Biên dịch và kiểm thử

Kho lưu trữ này chứa mã nguồn ứng dụng và các bài kiểm thử. Sau khi cài đặt Xcode, hãy làm theo hướng dẫn biên dịch và kiểm thử bằng dòng lệnh. Bạn không cần tệp dự án Xcode hay thư viện của bên thứ ba.

<details>
<summary>Biên dịch ứng dụng từ mã nguồn</summary>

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
<summary>Chạy kiểm thử</summary>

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

## Giấy phép

Oscilloscope được phát hành theo giấy phép [Apache License 2.0](../LICENSE).

> *Giấy phép mã nguồn mở này chỉ áp dụng cho phần mềm, không áp dụng cho bài hát [“テトリス”](https://youtu.be/Soy4jGPHr3g?si=1__t7mAdfNQ0w5Zn) được dùng trong video minh họa ở trên. Hãy ủng hộ tác giả **柊マグネタイト** nhé!*
