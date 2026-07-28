#if canImport(SwiftUI) && os(macOS)
import SwiftUI
import WidgetKit

/// Main content view providing tabs for widget customization.
struct ContentView: View {
    @State private var settings = WidgetSettings.load()
    @State private var selectedTab: Tab = .preview

    enum Tab: String, CaseIterable {
        case preview = "Preview"
        case background = "Background"
        case typography = "Typography"
        case settings = "Settings"
    }

    var body: some View {
        NavigationSplitView {
            List(Tab.allCases, id: \.self, selection: $selectedTab) { tab in
                Label(tab.rawValue, systemImage: iconForTab(tab))
                    .tag(tab)
            }
            .navigationTitle("Benidget")
            .listStyle(.sidebar)
        } detail: {
            detailView
                .frame(minWidth: 500)
        }
        .onChange(of: settings) { _, newSettings in
            newSettings.save()
            WidgetCenter.shared.reloadTimelines(ofKind: "BenidgetWidget")
        }
    }

    @ViewBuilder
    private var detailView: some View {
        switch selectedTab {
        case .preview:
            QuotePreviewView(settings: $settings)
        case .background:
            ImagePickerView(settings: $settings)
        case .typography:
            typographyView
        case .settings:
            SettingsView(settings: $settings)
        }
    }

    private var typographyView: some View {
        Form {
            Section("Font Style") {
                Picker("Font", selection: $settings.fontStyle) {
                    ForEach(QuoteFontStyle.allCases, id: \.self) { style in
                        Text(style.displayName)
                            .font(.custom(style.rawValue, size: 14))
                            .tag(style)
                    }
                }
                .pickerStyle(.radioGroup)
            }

            Section("Font Size") {
                HStack {
                    Text("Size: \(Int(settings.fontSize)) pt")
                    Slider(value: $settings.fontSize, in: 12...28, step: 1)
                }
            }

            Section("Text Color") {
                Picker("Color", selection: $settings.textColor) {
                    ForEach(QuoteTextColor.allCases, id: \.self) { color in
                        Text(color.displayName)
                            .tag(color)
                    }
                }
                .pickerStyle(.radioGroup)
            }

            Section("Effects") {
                Toggle("Text Shadow", isOn: $settings.textShadowEnabled)
            }
        }
        .formStyle(.grouped)
        .navigationTitle("Typography")
    }

    private func iconForTab(_ tab: Tab) -> String {
        switch tab {
        case .preview: return "eye"
        case .background: return "photo"
        case .typography: return "textformat"
        case .settings: return "gear"
        }
    }
}
#endif
