#if canImport(SwiftUI) && os(macOS)
import SwiftUI

/// Additional settings view for the widget.
struct SettingsView: View {
    @Binding var settings: WidgetSettings
    @State private var showingResetAlert = false

    var body: some View {
        Form {
            Section("Quote Display") {
                Toggle("Show Quote Source", isOn: $settings.showQuoteSource)

                Text("Quotes update every 10 minutes automatically via the widget timeline.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Section("About") {
                LabeledContent("App") {
                    Text("Benidget")
                }
                LabeledContent("Version") {
                    Text("1.0.0")
                }
                LabeledContent("Quotes") {
                    Text("\(KafkaQuotes.allQuotes.count) Kafka quotes")
                }
                LabeledContent("Widget Families") {
                    Text("Small, Medium, Large")
                }
            }

            Section("How to Use") {
                VStack(alignment: .leading, spacing: 8) {
                    instructionRow(number: 1, text: "Customize the widget appearance using the tabs on the left")
                    instructionRow(number: 2, text: "Add the widget to your desktop via the macOS widget gallery")
                    instructionRow(number: 3, text: "Right-click your desktop > Edit Widgets > Search for \"Kafka Quotes\"")
                    instructionRow(number: 4, text: "Choose your preferred widget size (Small, Medium, or Large)")
                    instructionRow(number: 5, text: "The widget will automatically update with a new quote every 10 minutes")
                }
            }

            Section("Reset") {
                Button("Reset All Settings to Defaults", role: .destructive) {
                    showingResetAlert = true
                }
            }
        }
        .formStyle(.grouped)
        .navigationTitle("Settings")
        .alert("Reset Settings", isPresented: $showingResetAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Reset", role: .destructive) {
                WidgetSettings.resetToDefaults()
                settings = WidgetSettings.load()
            }
        } message: {
            Text("This will reset all widget settings to their default values. This cannot be undone.")
        }
    }

    private func instructionRow(number: Int, text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Text("\(number).")
                .fontWeight(.bold)
                .frame(width: 20, alignment: .trailing)
            Text(text)
                .font(.callout)
        }
    }
}
#endif
