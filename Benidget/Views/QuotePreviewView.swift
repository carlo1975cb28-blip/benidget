#if canImport(SwiftUI) && os(macOS)
import SwiftUI

/// Shows a live preview of how the widget will look with current settings.
struct QuotePreviewView: View {
    @Binding var settings: WidgetSettings
    @State private var currentQuote = KafkaQuotes.randomQuote()

    var body: some View {
        VStack(spacing: 24) {
            Text("Widget Preview")
                .font(.title2)
                .fontWeight(.semibold)

            // Small widget preview
            VStack(spacing: 8) {
                Text("Small")
                    .font(.caption)
                    .foregroundColor(.secondary)
                widgetPreview(maxWidth: 170, maxHeight: 170)
            }

            // Medium widget preview
            VStack(spacing: 8) {
                Text("Medium")
                    .font(.caption)
                    .foregroundColor(.secondary)
                widgetPreview(maxWidth: 340, maxHeight: 170)
            }

            // Large widget preview
            VStack(spacing: 8) {
                Text("Large")
                    .font(.caption)
                    .foregroundColor(.secondary)
                widgetPreview(maxWidth: 340, maxHeight: 340)
            }

            Spacer()

            // Refresh button
            Button(action: { currentQuote = KafkaQuotes.randomQuote() }) {
                Label("Show Different Quote", systemImage: "arrow.clockwise")
            }
            .buttonStyle(.bordered)

            Text("The widget updates every 10 minutes automatically.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(24)
        .navigationTitle("Preview")
    }

    private func widgetPreview(maxWidth: CGFloat, maxHeight: CGFloat) -> some View {
        ZStack {
            // Background
            previewBackground

            // Quote text
            VStack(alignment: .leading, spacing: 8) {
                Spacer()
                Text(currentQuote.text)
                    .font(.custom(settings.fontStyle.rawValue, size: settings.fontSize))
                    .foregroundColor(previewTextColor)
                    .multilineTextAlignment(.leading)
                    .shadow(
                        color: settings.textShadowEnabled ? .black.opacity(0.5) : .clear,
                        radius: settings.textShadowEnabled ? 2 : 0
                    )

                if settings.showQuoteSource {
                    Text("- \(currentQuote.source)")
                        .font(.custom(settings.fontStyle.rawValue, size: settings.fontSize - 4))
                        .foregroundColor(previewTextColor.opacity(0.7))
                        .shadow(
                            color: settings.textShadowEnabled ? .black.opacity(0.5) : .clear,
                            radius: settings.textShadowEnabled ? 2 : 0
                        )
                }
                Spacer()
            }
            .padding(16)
        }
        .frame(maxWidth: maxWidth, maxHeight: maxHeight)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
    }

    @ViewBuilder
    private var previewBackground: some View {
        switch settings.backgroundMode {
        case .image:
            if let imageName = settings.selectedImageName,
               let data = ImageManager.loadImageData(name: imageName),
               let nsImage = NSImage(data: data) {
                Image(nsImage: nsImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .opacity(settings.backgroundOpacity)
            } else {
                // Fallback gradient when no image is available
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.1, green: 0.1, blue: 0.2),
                        Color(red: 0.2, green: 0.15, blue: 0.3)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .opacity(settings.backgroundOpacity)
            }
        case .solidColor:
            Color.black.opacity(settings.backgroundOpacity)
        }
    }

    private var previewTextColor: Color {
        switch settings.textColor {
        case .white: return .white
        case .black: return .black
        case .cream: return Color(red: 1.0, green: 0.99, blue: 0.82)
        case .lightGray: return Color(white: 0.85)
        case .darkGray: return Color(white: 0.3)
        case .amber: return Color(red: 1.0, green: 0.75, blue: 0.0)
        }
    }
}
#endif
