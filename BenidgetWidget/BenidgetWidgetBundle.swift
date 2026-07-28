#if canImport(WidgetKit)
import WidgetKit
import SwiftUI

/// The widget bundle entry point for the Benidget widget extension.
@main
struct BenidgetWidgetBundle: WidgetBundle {
    var body: some Widget {
        BenidgetWidget()
    }
}
#endif
