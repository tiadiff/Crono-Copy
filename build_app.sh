#!/bin/bash
# Builds ClipboardHistory.app for every Mac: Apple Silicon and Intel in the same app.
set -e

APP_NAME="ClipboardHistory"
APP_DIR="$APP_NAME.app"
BINARY_NAME="ClipboardManager"
VERSION="1.0.2"
MINIMUM_MACOS="11.0"

# Create directory structure
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR/Contents/MacOS"
mkdir -p "$APP_DIR/Contents/Resources"

# Compile the Swift code once for each processor, then join the two
BUILD_DIR="$(mktemp -d)"
for ARCH in arm64 x86_64; do
    swiftc -O -target "$ARCH-apple-macos$MINIMUM_MACOS" ClipboardManager.swift -o "$BUILD_DIR/$ARCH"
done
lipo -create "$BUILD_DIR/arm64" "$BUILD_DIR/x86_64" -output "$APP_DIR/Contents/MacOS/$BINARY_NAME"
rm -rf "$BUILD_DIR"

# Create Info.plist
cat > "$APP_DIR/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>$BINARY_NAME</string>
    <key>CFBundleIdentifier</key>
    <string>com.user.clipboardhistory</string>
    <key>CFBundleName</key>
    <string>$APP_NAME</string>
    <key>CFBundleShortVersionString</key>
    <string>$VERSION</string>
    <key>CFBundleVersion</key>
    <string>$VERSION</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSMinimumSystemVersion</key>
    <string>$MINIMUM_MACOS</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

# Sign it for this Mac: Apple Silicon does not start programs without a signature
codesign --force --sign - "$APP_DIR"

echo "App packaged as $APP_DIR"
