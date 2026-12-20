#!/bin/bash
# build-mac-test.sh <project|workspace> <scheme> <test-bundle-id> [derived-data]
# A Debug Mac build under its own bundle ID, ad hoc signed and sandboxed, so it never
# shares the container (files, defaults, local stores) of the owner's real app.
# Open it in the background with: open -g <printed path>
P=$1; SCHEME=$2; BID=$3; DD=${4:-build/mac-test}
[ -z "$BID" ] && { echo "usage: build-mac-test.sh <project|workspace> <scheme> <test-bundle-id> [derived-data]"; exit 2; }
case $BID in *.test|*.test.*) ;; *) echo "refusing: the test bundle ID should end in .test, got $BID"; exit 2;; esac
case $P in *.xcworkspace) SRC=(-workspace "$P");; *) SRC=(-project "$P");; esac
xcodebuild "${SRC[@]}" -scheme "$SCHEME" -configuration Debug -destination 'platform=macOS' \
  -derivedDataPath "$DD" PRODUCT_BUNDLE_IDENTIFIER="$BID" CODE_SIGNING_ALLOWED=NO build -quiet 2>&1 \
  | grep -E "error:" | head -30
[ "${PIPESTATUS[0]}" = 0 ] || { echo "build failed"; exit 1; }
APP=$(ls -d "$DD"/Build/Products/Debug/*.app | head -1)
ENT="$(dirname "$0")/test-mac.entitlements"
for X in "$APP"/Contents/PlugIns/*.appex; do [ -e "$X" ] && codesign -s - --force "$X" >/dev/null 2>&1; done
codesign -s - --force --entitlements "$ENT" "$APP" >/dev/null 2>&1 || { echo "signing failed"; exit 1; }
GOT=$(/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$APP/Contents/Info.plist")
[ "$GOT" = "$BID" ] || { echo "bundle ID came out as $GOT, not $BID: don't open it"; exit 1; }
echo "$APP"
