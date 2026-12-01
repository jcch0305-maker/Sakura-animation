#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
APP="A little place for us.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" build
SDK=$(xcrun --sdk macosx --show-sdk-path)
for ARCH in arm64 x86_64; do
  xcrun swiftc App.swift -O -sdk "$SDK" -target "$ARCH-apple-macos12.0" -framework Cocoa -framework WebKit -o "build/Sakura-$ARCH"
done
xcrun lipo -create build/Sakura-arm64 build/Sakura-x86_64 -output "$APP/Contents/MacOS/Sakura"
xcrun lipo -verify_arch arm64 x86_64 "$APP/Contents/MacOS/Sakura"
cp index.html "$APP/Contents/Resources/"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>A little place for us</string>
<key>CFBundleDisplayName</key><string>A little place for us</string>
<key>CFBundleExecutable</key><string>Sakura</string>
<key>CFBundleIdentifier</key><string>local.sakura.wallpaper</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>1</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>LSMinimumSystemVersion</key><string>12.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign --force --sign - "$APP"
codesign --verify --strict --verbose=2 "$APP"
rm -f Sakura-macOS.zip
ditto -c -k --sequesterRsrc --keepParent "$APP" Sakura-macOS.zip
