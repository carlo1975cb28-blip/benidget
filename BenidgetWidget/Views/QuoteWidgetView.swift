#if canImport(WidgetKit)
import WidgetKit
import SwiftUI

// MARK: - Main Widget View

/// The main view displayed in the widget, adapting layout based on widget family.
struct QuoteWidgetView: View {
    let entry: QuoteEntry

    @Environment(\.widgetFamily) var widgetFamily

    var body: some View {
        ZStack {
            // Background
            backgroundView

            // Quote overlay
            quoteOverlay
        }
    }

    // MARK: - Background

    @ViewBuilder
    private var backgroundView: some View {
        switch entry.settings.backgroundMode {
        case .image:
            if let imageName = entry.settings.selectedImageName {
                if ImageManager.isBundledImage(name: imageName) {
                    // Load from asset catalog
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .overlay(
                            Color.black.opacity(1.0 - entry.settings.backgroundOpacity)
                        )
                } else {
                    // Load from shared container
                    if let data = ImageManager.loadImageData(name: imageName),
                       let nsImage = NSImage(data: data) {
                        Image(nsImage: nsImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .overlay(
                                Color.black.opacity(1.0 - entry.settings.backgroundOpacity)
                            )
                    } else {
                        defaultBackground
                    }
                }
            } else {
                defaultBackground
            }
        case .solidColor:
            Color.black.opacity(entry.settings.backgroundOpacity)
        }
    }

    private var defaultBackground: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(red: 0.1, green: 0.1, blue: 0.2),
                Color(red: 0.2, green: 0.15, blue: 0.3)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    // MARK: - Quote Overlay

    @ViewBuilder
    private var quoteOverlay: some View {
        switch widgetFamily {
        case .systemSmall:
            smallQuoteView
        case .systemMedium:
            mediumQuoteView
        case .systemLarge:
            largeQuoteView
        default:
            mediumQuoteView
        }
    }

    private var smallQuoteView: some View {
        VStack(alignment: .leading, spacing: 4) {
            Spacer()
            Text(entry.quote.text)
                .font(.custom(entry.settings.fontStyle.rawValue, size: entry.settings.fontSize - 2))
                .foregroundColor(textColor)
                .lineLimit(4)
                .multilineTextAlignment(.leading)
                .shadow(color: shadowColor, radius: shadowRadius)
            Spacer()
        }
        .padding(12)
    }

    private var mediumQuoteView: some View {
        VStack(alignment: .leading, spacing: 6) {
            Spacer()
            Text(entry.quote.text)
                .font(.custom(entry.settings.fontStyle.rawValue, size: entry.settings.fontSize))
                .foregroundColor(textColor)
                .lineLimit(5)
                .multilineTextAlignment(.leading)
                .shadow(color: shadowColor, radius: shadowRadius)

            if entry.settings.showQuoteSource {
                Text("- \(entry.quote.source)")
                    .font(.custom(entry.settings.fontStyle.rawValue, size: entry.settings.fontSize - 4))
                    .foregroundColor(textColor.opacity(0.7))
                    .shadow(color: shadowColor, radius: shadowRadius)
            }
            Spacer()
        }
        .padding(16)
    }

    private var largeQuoteView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Spacer()

            // Decorative opening quote mark
            Text("\u{201C}")
                .font(.system(size: 40, weight: .bold))
                .foregroundColor(textColor.opacity(0.5))

            Text(entry.quote.text)
                .font(.custom(entry.settings.fontStyle.rawValue, size: entry.settings.fontSize + 2))
                .foregroundColor(textColor)
                .multilineTextAlignment(.leading)
                .shadow(color: shadowColor, radius: shadowRadius)

            if entry.settings.showQuoteSource {
                HStack {
                    Spacer()
                    Text("- Franz Kafka, \(entry.quote.source)")
                        .font(.custom(entry.settings.fontStyle.rawValue, size: entry.settings.fontSize - 2))
                        .foregroundColor(textColor.opacity(0.7))
                        .italic()
                        .shadow(color: shadowColor, radius: shadowRadius)
                }
            }

            Spacer()
        }
        .padding(20)
    }

    // MARK: - Styling Helpers

    private var textColor: Color {
        switch entry.settings.textColor {
        case .white: return .white
        case .black: return .black
        case .cream: return Color(red: 1.0, green: 0.99, blue: 0.82)
        case .lightGray: return Color(white: 0.85)
        case .darkGray: return Color(white: 0.3)
        case .amber: return Color(red: 1.0, green: 0.75, blue: 0.0)
        }
    }

    private var shadowColor: Color {
        entry.settings.textShadowEnabled ? .black.opacity(0.5) : .clear
    }

    private var shadowRadius: CGFloat {
        entry.settings.textShadowEnabled ? 2.0 : 0.0
    }
}
#endif
