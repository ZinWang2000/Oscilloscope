import Foundation

/// A nil preference follows macOS. Only stable language tags are stored in Settings.
enum AppLanguage: String, CaseIterable, Codable {
    case simplified = "zh-Hans", traditional = "zh-Hant"
    case en, ja, ko, fr, de, es, pt, it, ru, tr, id, th, vi

    var name: String {
        switch self {
        case .simplified: return "简体中文"
        case .traditional: return "繁體中文"
        case .en: return "English"
        case .ja: return "日本語"
        case .ko: return "한국어"
        case .fr: return "Français"
        case .de: return "Deutsch"
        case .es: return "Español"
        case .pt: return "Português"
        case .it: return "Italiano"
        case .ru: return "Русский"
        case .tr: return "Türkçe"
        case .id: return "Bahasa Indonesia"
        case .th: return "ไทย"
        case .vi: return "Tiếng Việt"
        }
    }

    static func resolve(_ choice: AppLanguage?, preferred: [String] = Locale.preferredLanguages) -> AppLanguage {
        if let choice { return choice }
        for identifier in preferred {
            let language = Locale.Language(identifier: identifier)
            guard let code = language.languageCode?.identifier else { continue }
            if code == "zh" {
                // Locale infers the script from the region when no script was supplied.
                return language.script?.identifier == "Hant" ? .traditional : .simplified
            }
            if let match = AppLanguage(rawValue: code) { return match }
        }
        return .en
    }
}

enum Message: String, CaseIterable {
    case desktop, spectrum, resume, pause, show, hide, fft, bars, standard, fast, fine
    case interpolation, interpolationOff, interpolationLinear, interpolationHighPrecision
    case colors, size, opacity, gain, peaks, lock, pass, passHint, floating, floatingHint, center
    case language, system, retry, privacy, quit
    case hidden, paused, connecting, waiting, quiet, playing
    case tapFailed, deviceFailed, formatFailed, unsupported, callbackFailed, callbackMissing, startFailed, unknownError
    case aurora, sunset, tropical, ocean, sakura, neon, amber, rose, mint, rainbow, moon, graphite
}

/// Load the chosen .lproj directly so switching languages never changes global preferences.
struct Strings {
    let language: AppLanguage
    private let selected: Bundle?
    private let fallback: Bundle?

    init(_ language: AppLanguage, resources: URL? = Bundle.main.resourceURL) {
        self.language = language
        func bundle(_ language: AppLanguage) -> Bundle? {
            guard let resources else { return nil }
            return Bundle(url: resources.appendingPathComponent(language.rawValue + ".lproj"))
        }
        selected = bundle(language)
        fallback = bundle(.en)
    }

    subscript(_ message: Message) -> String {
        let key = message.rawValue
        let value = selected?.localizedString(forKey: key, value: nil, table: nil)
        if let value, value != key { return value }
        return fallback?.localizedString(forKey: key, value: nil, table: nil) ?? key
    }
}
