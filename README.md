# Benidget - Kafka Quotes Desktop Widget

A macOS desktop widget app that displays beautiful Franz Kafka quotes with fully customizable backgrounds, typography, and styling. The widget updates every 10 minutes with a new quote.

## Features

- **30+ Curated Kafka Quotes** from The Metamorphosis, The Trial, The Castle, aphorisms, letters, and diaries
- **Fully Customizable Widget** with selectable background images, font styles, text colors, and opacity
- **Multiple Widget Sizes** supporting small, medium, and large macOS desktop widget families
- **10-Minute Auto-Updates** with fresh quotes rotating automatically throughout the day
- **Settings App** for live previewing and customizing the widget appearance
- **Custom Images** add your own background images via the companion app

## Requirements

- macOS 14.0+ (Sonoma)
- Xcode 15.0+
- Apple Silicon (M1/M2/M3/M4) or Intel Mac

## Project Structure

```
benidget/
  Package.swift                         # SPM manifest for syntax validation
  Sources/Shared/                       # Shared code between app and widget
    KafkaQuotes.swift                   # 30+ curated Kafka quotes
    WidgetSettings.swift                # Settings model with UserDefaults persistence
    ImageManager.swift                  # Image loading/saving utilities
  Benidget/                             # Main app (customization UI)
    BenidgetApp.swift                   # App entry point
    Views/
      ContentView.swift                 # Main navigation and tabs
      ImagePickerView.swift             # Background image selection
      QuotePreviewView.swift            # Live widget preview
      SettingsView.swift                # Additional settings
  BenidgetWidget/                       # Widget extension
    BenidgetWidget.swift                # Widget configuration
    BenidgetWidgetBundle.swift          # Widget bundle entry
    Provider/
      QuoteTimelineProvider.swift       # Timeline with 10-min updates
    Views/
      QuoteWidgetView.swift             # Widget display (small/medium/large)
  Benidget.entitlements                 # App entitlements
  BenidgetWidget.entitlements           # Widget entitlements
```

## Xcode Setup Instructions

Since this project uses WidgetKit (which requires Xcode for building), follow these steps to set up the Xcode project:

### Step 1: Create a New Xcode Project

1. Open Xcode 15+
2. File > New > Project
3. Select **macOS > App**
4. Configure:
   - Product Name: `Benidget`
   - Team: Your development team
   - Organization Identifier: `com.benidget`
   - Interface: SwiftUI
   - Language: Swift
   - Minimum Deployment: macOS 14.0

### Step 2: Add the Widget Extension Target

1. File > New > Target
2. Select **macOS > Widget Extension**
3. Configure:
   - Product Name: `BenidgetWidget`
   - Uncheck "Include Configuration App Intent" (we use StaticConfiguration)
   - Activate the scheme when prompted

### Step 3: Configure App Groups

1. Select the **Benidget** app target > Signing & Capabilities
2. Click "+ Capability" > App Groups
3. Add: `group.com.benidget.shared`
4. Repeat for the **BenidgetWidget** target

### Step 4: Add Source Files

1. Delete the auto-generated template files from Xcode
2. Add the source files from this repository:
   - Drag `Sources/Shared/` into both targets (check both Benidget and BenidgetWidget as members)
   - Drag `Benidget/` files into the Benidget app target
   - Drag `BenidgetWidget/` files into the BenidgetWidget target
3. Remove the `#if canImport(...)` guards from the files (they are only needed for Linux syntax checking)

### Step 5: Set Entitlements

1. For the Benidget target, set the entitlements file to `Benidget.entitlements`
2. For the BenidgetWidget target, set to `BenidgetWidget.entitlements`

### Step 6: Build and Run

1. Select the **Benidget** scheme
2. Build and Run (Cmd+R)
3. The settings app will open where you can customize the widget
4. To add the widget: Right-click Desktop > Edit Widgets > Search "Kafka Quotes"

## Usage

### Customizing the Widget

1. Launch the **Benidget** app
2. Use the sidebar to navigate:
   - **Preview** - See how your widget will look in different sizes
   - **Background** - Choose a background image or solid color
   - **Typography** - Select font style, size, and text color
   - **Settings** - Additional options and reset to defaults
3. Changes are saved automatically and reflected in the widget

### Adding the Widget to Your Desktop

1. Right-click on your macOS desktop
2. Select "Edit Widgets..."
3. Search for "Kafka Quotes"
4. Drag the widget to your desired location
5. Choose your preferred size (Small, Medium, or Large)

## Technical Details

- **App Group**: `group.com.benidget.shared` enables data sharing between the app and widget
- **Timeline Updates**: The widget uses `TimelineReloadPolicy.after` with a 10-minute interval
- **Quote Selection**: Quotes are selected using a time-seeded algorithm ensuring variety
- **Image Storage**: User images are saved to the shared app group container

## License

MIT License
