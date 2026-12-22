import Foundation

/// Run from the repository root, or pass an app's Contents/Resources directory.
@main
struct LocalizationTests {
    static func testMatching() {
        let codes: Set<String> = ["zh-Hans", "zh-Hant", "en", "ja", "ko", "fr", "de", "es",
                                  "pt", "it", "ru", "tr", "id", "th", "vi"]
        precondition(Set(AppLanguage.allCases.map(\.rawValue)) == codes)
        precondition(Set(AppLanguage.allCases.map(\.name)).count == codes.count)
        for language in AppLanguage.allCases {
            precondition(AppLanguage.resolve(nil, preferred: [language.rawValue]) == language)
            precondition(AppLanguage.resolve(language, preferred: ["ko-KR", "en"]) == language)
        }

        let cases: [([String], AppLanguage)] = [
            ([], .en), (["ar-EG", "nl-NL"], .en),
            (["nl-NL", "pt-BR", "fr-CA"], .pt), (["fr-CA", "ja-JP"], .fr),
            (["zh"], .simplified), (["zh-CN"], .simplified), (["zh-SG"], .simplified),
            (["zh-TW"], .traditional), (["zh-HK"], .traditional), (["zh-MO"], .traditional),
            (["zh-Hans-HK"], .simplified), (["zh-Hant-CN"], .traditional)
        ]
        for (preferences, expected) in cases {
            precondition(AppLanguage.resolve(nil, preferred: preferences) == expected, "\(preferences)")
        }
        print("Passed language preferences, region and script matching, overrides and English fallback")
    }

    // Read the table independently so an English fallback cannot mask a missing translation.
    // PropertyListSerialization handles source .strings files and compiled binary plists.
    static func table(_ name: String, in directory: URL) throws -> [String: String] {
        let url = directory.appendingPathComponent(name + ".strings")
        let data = try Data(contentsOf: url)
        let plist = try PropertyListSerialization.propertyList(from: data, format: nil)
        guard let values = plist as? [String: String] else { fatalError("Invalid table at \(url.path)") }
        return values
    }

    static func testResources(_ resources: URL) throws {
        let keys = Set(Message.allCases.map(\.rawValue))
        let permission = "NSAudioCaptureUsageDescription"
        var prompts = Set<String>()
        for language in AppLanguage.allCases {
            let directory = resources.appendingPathComponent(language.rawValue + ".lproj")
            guard let bundle = Bundle(url: directory) else { fatalError("Cannot open \(directory.path)") }
            let strings = Strings(language, resources: resources)
            let values = try table("Localizable", in: directory)
            let difference = keys.symmetricDifference(values.keys)
            precondition(difference.isEmpty, "\(language) mismatched keys \(difference.sorted())")
            for message in Message.allCases {
                let key = message.rawValue
                let value = bundle.localizedString(forKey: key, value: nil, table: "Localizable")
                precondition(value != key && !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                precondition(value == values[key] && strings[message] == value, "\(language) / \(key)")
            }
            let info = try table("InfoPlist", in: directory)
            let prompt = bundle.localizedString(forKey: permission, value: nil, table: "InfoPlist")
            precondition(prompt != permission && !prompt.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            precondition(prompt == info[permission], "\(language) / \(permission)")
            prompts.insert(prompt)
        }
        precondition(prompts.count == AppLanguage.allCases.count, "Duplicate permission translations")
        print("Passed \(AppLanguage.allCases.count) languages, \(keys.count) messages each and all audio permission descriptions")
    }

    static func main() throws {
        testMatching()
        let path = CommandLine.arguments.dropFirst().first ?? "Oscilloscope"
        try testResources(URL(fileURLWithPath: path, isDirectory: true))
    }
}
