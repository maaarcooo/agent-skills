#!/bin/bash
# build-ios.sh <project|workspace> <scheme> <simulator-udid> [derived-data]
# A Debug build for one simulator. Prints only errors, then "build exit N".
# Install and run it with:
#   xcrun simctl install <udid> <derived>/Build/Products/Debug-iphonesimulator/<App>.app
#   xcrun simctl launch --terminate-running-process <udid> <bundle-id>
P=$1; SCHEME=$2; UDID=$3; DD=${4:-build/dev}
[ -z "$UDID" ] && { echo "usage: build-ios.sh <project|workspace> <scheme> <simulator-udid> [derived-data]"; exit 2; }
case $P in *.xcworkspace) SRC=(-workspace "$P");; *) SRC=(-project "$P");; esac
xcodebuild "${SRC[@]}" -scheme "$SCHEME" -configuration Debug -destination "id=$UDID" \
  -derivedDataPath "$DD" build -quiet 2>&1 | grep -E "error:" | grep -v "/$DD/" | head -30
echo "build exit ${PIPESTATUS[0]}"
