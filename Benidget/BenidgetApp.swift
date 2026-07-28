#if canImport(SwiftUI) && os(macOS)
import SwiftUI

/// Main entry point for the Benidget customization app.
@main
struct BenidgetApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.titleBar)
        .defaultSize(width: 800, height: 600)
    }
}
#endif
