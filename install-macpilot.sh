
#!/bin/bash
set -e

VERSION="1.0.1"

ZIP_URL="https://github.com/No1-design/homebrew-macpilot/releases/download/v${VERSION}/MacPilot.zip"

EXPECTED_SHA256="bcba00fc9c2f0aaa7dbfdcec52abe0e21d618ac91eaf91c80b64be7a3250a786"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

echo "================================"
echo "       MacPilot Installer"
echo "================================"

echo "Downloading MacPilot ${VERSION}..."

curl -fL --retry 3 "$ZIP_URL" -o "$WORK/MacPilot.zip"

echo "Checking download integrity..."

ACTUAL_SHA256=$(shasum -a 256 "$WORK/MacPilot.zip" | awk '{print $1}')

if [ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]; then
    echo "ERROR: Checksum verification failed."
    exit 1
fi

echo "Checking ZIP..."
unzip -tq "$WORK/MacPilot.zip"

echo "Extracting..."
ditto -x -k "$WORK/MacPilot.zip" "$WORK"

APP="$WORK/MacPilot.app"

if [ ! -x "$APP/Contents/MacOS/LockByVoice" ]; then
    echo "ERROR: MacPilot app is incomplete."
    exit 1
fi

echo "Checking application identity..."

BUNDLE_ID=$(/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$APP/Contents/Info.plist")

if [ "$BUNDLE_ID" != "com.local.macpilot" ]; then
    echo "ERROR: Unexpected application identity."
    exit 1
fi

INSTALL_DIR="$HOME/Applications"
mkdir -p "$INSTALL_DIR"

echo "Installing MacPilot for the current user..."

ditto "$APP" "$INSTALL_DIR/MacPilot.app"

echo "Opening MacPilot..."
open "$INSTALL_DIR/MacPilot.app"

echo "================================"
echo "MacPilot installation complete!"
echo "Installed at: $INSTALL_DIR/MacPilot.app"
echo "================================"
