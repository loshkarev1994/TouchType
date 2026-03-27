#!/bin/bash

# TouchType Project Setup Script
# Run this after installing Xcode

set -e

echo "🔧 TouchType Setup Script"
echo "========================="

# Check Xcode
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode is not installed!"
    echo "Please install Xcode from the App Store first."
    exit 1
fi

XCODE_VERSION=$(xcodebuild -version | head -n1)
echo "✅ Found: $XCODE_VERSION"

# Accept Xcode license if needed
echo "📝 Accepting Xcode license..."
sudo xcodebuild -license accept 2>/dev/null || true

# Install XcodeGen if not present
if ! command -v xcodegen &> /dev/null; then
    echo "📦 Installing XcodeGen..."
    if command -v brew &> /dev/null; then
        brew install xcodegen
    else
        echo "❌ Homebrew not found. Install XcodeGen manually:"
        echo "   brew install xcodegen"
        echo "   Or: mint install yonaskolb/XcodeGen"
        exit 1
    fi
fi

echo "✅ XcodeGen installed"

# Generate Xcode project
echo "🔨 Generating Xcode project..."
cd "$(dirname "$0")"
xcodegen generate

echo "✅ Project generated: TouchType.xcodeproj"

# Open in Xcode
echo "🚀 Opening project in Xcode..."
open TouchType.xcodeproj

echo ""
echo "================================"
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Select 'TouchType' target"
echo "2. Choose an iPad simulator"
echo "3. Press ⌘R to build and run"
echo "4. Connect external keyboard for testing"
echo "================================"
