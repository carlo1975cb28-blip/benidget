import Foundation

/// App group identifier used for sharing data between the main app and the widget extension.
public let appGroupIdentifier = "group.com.benidget.shared"

/// Available font styles for quote display.
public enum QuoteFontStyle: String, Codable, CaseIterable, Sendable {
    case serif = "Georgia"
    case sansSerif = "Helvetica Neue"
    case monospace = "Menlo"
    case rounded = "SF Pro Rounded"
    case classic = "Baskerville"
    case modern = "Avenir Next"

    public var displayName: String {
        switch self {
        case .serif: return "Serif (Georgia)"
        case .sansSerif: return "Sans Serif (Helvetica Neue)"
        case .monospace: return "Monospace (Menlo)"
        case .rounded: return "Rounded (SF Pro Rounded)"
        case .classic: return "Classic (Baskerville)"
        case .modern: return "Modern (Avenir Next)"
        }
    }
}

/// Available text colors for quote display.
public enum QuoteTextColor: String, Codable, CaseIterable, Sendable {
    case white
    case black
    case cream
    case lightGray
    case darkGray
    case amber

    public var displayName: String {
        switch self {
        case .white: return "White"
        case .black: return "Black"
        case .cream: return "Cream"
        case .lightGray: return "Light Gray"
        case .darkGray: return "Dark Gray"
        case .amber: return "Amber"
        }
    }
}

/// Available widget background options.
public enum BackgroundMode: String, Codable, Sendable {
    case image
    case solidColor
}

/// Settings model for the Benidget widget.
/// Stored in UserDefaults via the shared app group so both the app and widget can access them.
public struct WidgetSettings: Codable, Sendable, Equatable {
    public var fontStyle: QuoteFontStyle
    public var textColor: QuoteTextColor
    public var fontSize: Double
    public var backgroundMode: BackgroundMode
    public var selectedImageName: String?
    public var backgroundOpacity: Double
    public var showQuoteSource: Bool
    public var textShadowEnabled: Bool

    public init(
        fontStyle: QuoteFontStyle = .serif,
        textColor: QuoteTextColor = .white,
        fontSize: Double = 16.0,
        backgroundMode: BackgroundMode = .image,
        selectedImageName: String? = "default_bg_1",
        backgroundOpacity: Double = 0.7,
        showQuoteSource: Bool = true,
        textShadowEnabled: Bool = true
    ) {
        self.fontStyle = fontStyle
        self.textColor = textColor
        self.fontSize = fontSize
        self.backgroundMode = backgroundMode
        self.selectedImageName = selectedImageName
        self.backgroundOpacity = backgroundOpacity
        self.showQuoteSource = showQuoteSource
        self.textShadowEnabled = textShadowEnabled
    }

    // MARK: - UserDefaults Keys

    private static let settingsKey = "widget_settings"

    // MARK: - Persistence

    /// Returns the shared UserDefaults suite for the app group.
    public static func sharedDefaults() -> UserDefaults? {
        UserDefaults(suiteName: appGroupIdentifier)
    }

    /// Saves the settings to the shared UserDefaults.
    public func save() {
        guard let defaults = Self.sharedDefaults() else { return }
        if let data = try? JSONEncoder().encode(self) {
            defaults.set(data, forKey: Self.settingsKey)
        }
    }

    /// Loads settings from the shared UserDefaults, returning defaults if none are saved.
    public static func load() -> WidgetSettings {
        guard let defaults = sharedDefaults(),
              let data = defaults.data(forKey: settingsKey),
              let settings = try? JSONDecoder().decode(WidgetSettings.self, from: data)
        else {
            return WidgetSettings()
        }
        return settings
    }

    /// Resets all settings to their default values.
    public static func resetToDefaults() {
        let defaults = WidgetSettings()
        defaults.save()
    }
}
