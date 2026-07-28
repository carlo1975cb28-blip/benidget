#if canImport(WidgetKit)
import WidgetKit
import SwiftUI

/// Timeline entry representing a single snapshot of widget content.
struct QuoteEntry: TimelineEntry {
    let date: Date
    let quote: KafkaQuotes.Quote
    let settings: WidgetSettings
}

/// Provides timeline entries for the Benidget widget.
/// Updates every 10 minutes with a new Kafka quote.
struct QuoteTimelineProvider: TimelineProvider {

    typealias Entry = QuoteEntry

    /// Provides a placeholder entry for the widget gallery.
    func placeholder(in context: Context) -> QuoteEntry {
        QuoteEntry(
            date: Date(),
            quote: KafkaQuotes.Quote(
                text: "A book must be the axe for the frozen sea within us.",
                source: "Franz Kafka"
            ),
            settings: WidgetSettings()
        )
    }

    /// Provides a snapshot for quick display (e.g., widget gallery preview).
    func getSnapshot(in context: Context, completion: @escaping (QuoteEntry) -> Void) {
        let settings = WidgetSettings.load()
        let quote = KafkaQuotes.quoteForCurrentInterval()
        let entry = QuoteEntry(date: Date(), quote: quote, settings: settings)
        completion(entry)
    }

    /// Generates a timeline of entries with 10-minute update intervals.
    func getTimeline(in context: Context, completion: @escaping (Timeline<QuoteEntry>) -> Void) {
        let settings = WidgetSettings.load()
        let currentDate = Date()
        var entries: [QuoteEntry] = []

        // Generate entries for the next 2 hours (12 entries at 10-minute intervals)
        for offset in 0..<12 {
            let entryDate = Calendar.current.date(
                byAdding: .minute,
                value: offset * 10,
                to: currentDate
            ) ?? currentDate

            // Use each entry's own time slot for quote selection to avoid collisions
            // at the 37-quote boundary. Each 10-minute window gets a unique index
            // derived from its own timestamp rather than a shared base.
            let quoteIndex = Int(entryDate.timeIntervalSince1970 / 600)
            let quote = KafkaQuotes.quote(at: quoteIndex)

            let entry = QuoteEntry(
                date: entryDate,
                quote: quote,
                settings: settings
            )
            entries.append(entry)
        }

        // Refresh after 10 minutes to get fresh settings
        let refreshDate = Calendar.current.date(
            byAdding: .minute,
            value: 10,
            to: currentDate
        ) ?? currentDate

        let timeline = Timeline(entries: entries, policy: .after(refreshDate))
        completion(timeline)
    }
}
#endif
