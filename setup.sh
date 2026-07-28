#!/bin/bash
#
# Benidget - Xcode Project Setup
#
# This script generates the Benidget.xcodeproj using XcodeGen.
# Run this once after cloning the repository.
#

set -e

echo "=== Benidget Xcode Project Setup ==="
echo ""

# Check if we're on macOS
if [[ "$(uname)" != "Darwin" ]]; then
    echo "Error: This script must be run on macOS."
    echo "Xcode and XcodeGen are required to generate the project."
    exit 1
fi

# Check for xcodegen
if ! command -v xcodegen &> /dev/null; then
    echo "XcodeGen not found. Installing via Homebrew..."
    echo ""

    # Check for Homebrew
    if ! command -v brew &> /dev/null; then
        echo "Error: Homebrew is required to install XcodeGen."
        echo "Install Homebrew from https://brew.sh and try again."
        echo ""
        echo "Alternatively, install XcodeGen manually:"
        echo "  https://github.com/yonaskolb/XcodeGen#installing"
        exit 1
    fi

    brew install xcodegen
    echo ""
fi

echo "Generating Xcode project from project.yml..."
echo ""

xcodegen generate

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Next steps:"
echo "  1. Open Benidget.xcodeproj in Xcode"
echo "  2. Select your development team in Signing & Capabilities"
echo "     (for both Benidget and BenidgetWidgetExtension targets)"
echo "  3. Build and Run (Cmd+R)"
echo ""
echo "To add the widget to your desktop:"
echo "  - Right-click Desktop > Edit Widgets > Search 'Kafka Quotes'"
echo ""
