#if canImport(WidgetKit)
import WidgetKit
import SwiftUI

/// The main widget configuration for Benidget.
/// Displays Franz Kafka quotes with customizable backgrounds and styling.
struct BenidgetWidget: Widget {
    let kind: String = "BenidgetWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QuoteTimelineProvider()) { entry in
            QuoteWidgetView(entry: entry)
        }
        .configurationDisplayName("Kafka Quotes")
        .description("Displays inspirational Franz Kafka quotes with customizable backgrounds.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

// MARK: - Preview

#if DEBUG
struct BenidgetWidget_Previews: PreviewProvider {
    static var previews: some View {
        let entry = QuoteEntry(
            date: Date(),
            quote: KafkaQuotes.Quote(
                text: "A book must be the axe for the frozen sea within us.",
                source: "Letters to Felice"
            ),
            settings: WidgetSettings()
        )

        QuoteWidgetView(entry: entry)
            .previewContext(WidgetPreviewContext(family: .systemMedium))
    }
}
#endif
#endif
