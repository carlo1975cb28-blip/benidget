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

## Quick Start

This project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen) to generate the Xcode project from a `project.yml` spec. No manual target/entitlement/source configuration is needed.

### Option A: Run the setup script (recommended)

```bash
git clone https://github.com/carlo1975cb28-blip/benidget.git
cd benidget
./setup.sh
```

The script will:
- Install XcodeGen via Homebrew (if not already installed)
- Generate `Benidget.xcodeproj` from `project.yml`
- Print next steps

Then open the generated project in Xcode, set your development team signing, and build.

### Option B: Run XcodeGen manually

If you already have XcodeGen installed:

```bash
git clone https://github.com/carlo1975cb28-blip/benidget.git
cd benidget
xcodegen generate
open Benidget.xcodeproj
```

### After opening in Xcode

1. Select your **Development Team** in Signing & Capabilities for both targets:
   - `Benidget` (the main app)
   - `BenidgetWidgetExtension` (the widget)
2. Select the **Benidget** scheme
3. Build and Run (Cmd+R)
4. To add the widget to your desktop: Right-click Desktop > Edit Widgets > Search "Kafka Quotes"

> **Note:** The `.xcodeproj` is not checked into version control. It is generated from `project.yml` and can be regenerated at any time by running `xcodegen generate`.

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
