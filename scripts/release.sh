#!/bin/zsh
# Release build: archive the iOS container (which embeds the watch app) and
# export a package for App Store Connect. Uploading is a separate, manual
# step (Transporter or Xcode Organizer), so this script publishes nothing.
#
#   scripts/release.sh
#
# The App Store has no watchOS platform, so the container scheme is archived
# against generic/platform=iOS, never the watch target (README decision 10).
# The build number is raised by scripts/bump-build.sh at every run: App
# Store Connect refuses a build number it has already accepted.
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"
cd "$(dirname "$0")/.."

if [[ ! -f secrets.env ]]; then
  echo "secrets.env is missing. Copy secrets.env.example and fill in DEVELOPMENT_TEAM." >&2
  exit 1
fi
source ./secrets.env
: "${DEVELOPMENT_TEAM:?set DEVELOPMENT_TEAM in secrets.env}"

ARCHIVE=./build-archive-dist/ZipFlip.xcarchive
EXPORT=./build-export
LOG=release.log
: > "$LOG"
rm -rf "$ARCHIVE" "$EXPORT"
mkdir -p build-archive-dist

echo "version $(scripts/bump-build.sh)"

echo "generating project"
xcodegen generate >> "$LOG" 2>&1

echo "archiving ZipFlip (Release, iOS container with the watch app)"
if ! xcodebuild -project ZipFlip.xcodeproj -scheme ZipFlip -configuration Release \
    -destination "generic/platform=iOS" -archivePath "$ARCHIVE" \
    -allowProvisioningUpdates DEVELOPMENT_TEAM="$DEVELOPMENT_TEAM" archive >> "$LOG" 2>&1; then
  grep -E "error:|error " "$LOG" | head -n 20 >&2 || true
  echo "archive failed, see $LOG" >&2
  exit 1
fi

# Without the embedded watch app the package would contain no app at all.
if [[ ! -d "$ARCHIVE/Products/Applications/ZipFlip.app/Watch/ZipFlipWatch.app" ]]; then
  echo "the archive has no Watch/ZipFlipWatch.app inside ZipFlip.app, see $LOG" >&2
  exit 1
fi

PLIST=$(mktemp -t zipflip-export).plist
trap 'rm -f "$PLIST"' EXIT
cat > "$PLIST" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>method</key><string>app-store-connect</string>
  <key>teamID</key><string>$DEVELOPMENT_TEAM</string>
  <key>signingStyle</key><string>automatic</string>
  <key>uploadSymbols</key><true/>
  <key>destination</key><string>export</string>
  <key>manageAppVersionAndBuildNumber</key><false/>
</dict>
</plist>
PLIST

echo "exporting for App Store Connect"
# Export shells out to rsync; Homebrew's rsync 3.x on PATH breaks it with
# "rsync error: syntax or usage error" and "Copy failed", so use the system one.
if ! PATH="/usr/bin:/bin:/usr/sbin:/sbin" xcodebuild -exportArchive -archivePath "$ARCHIVE" -exportOptionsPlist "$PLIST" \
    -exportPath "$EXPORT" -allowProvisioningUpdates >> "$LOG" 2>&1; then
  grep -E "error:|error " "$LOG" | head -n 20 >&2 || true
  echo "export failed, see $LOG" >&2
  exit 1
fi

IPA="$EXPORT/ZipFlip.ipa"
[[ -f "$IPA" ]] || { echo "export produced no $IPA, see $LOG" >&2; exit 1; }

# Read the version from the package itself: that is what App Review sees.
TMP=$(mktemp -d)
unzip -q -o "$IPA" "Payload/ZipFlip.app/Info.plist" "Payload/ZipFlip.app/Watch/ZipFlipWatch.app/Info.plist" -d "$TMP"
PB=/usr/libexec/PlistBuddy
VERSION=$($PB -c "Print :CFBundleShortVersionString" "$TMP/Payload/ZipFlip.app/Info.plist")
BUILD=$($PB -c "Print :CFBundleVersion" "$TMP/Payload/ZipFlip.app/Info.plist")
WVERSION=$($PB -c "Print :CFBundleShortVersionString" "$TMP/Payload/ZipFlip.app/Watch/ZipFlipWatch.app/Info.plist")
WBUILD=$($PB -c "Print :CFBundleVersion" "$TMP/Payload/ZipFlip.app/Watch/ZipFlipWatch.app/Info.plist")
rm -rf "$TMP"
if [[ "$VERSION/$BUILD" != "$WVERSION/$WBUILD" ]]; then
  echo "container $VERSION ($BUILD) and watch app $WVERSION ($WBUILD) differ" >&2
  exit 1
fi

mkdir -p releases
cp "$IPA" "releases/ZipFlip-$VERSION-$BUILD.ipa"
echo "done: releases/ZipFlip-$VERSION-$BUILD.ipa (version $VERSION, build $BUILD)"
echo "upload it with Transporter, or Xcode Organizer from $ARCHIVE"
