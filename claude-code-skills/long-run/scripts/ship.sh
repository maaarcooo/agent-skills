#!/bin/bash
# ship.sh <project|workspace> <scheme> <team-id> <out-dir> [iOS] [macOS]
# Archives a Release build for each platform and uploads it to App Store Connect.
# Only when the owner asks. Bump the version and build number first.
set -e
[ $# -ge 4 ] || { echo "usage: ship.sh <project|workspace> <scheme> <team-id> <out-dir> [iOS] [macOS]"; exit 2; }
P=$1; SCHEME=$2; TEAM=$3; OUT=$4; shift 4
PLATFORMS=("$@"); [ ${#PLATFORMS[@]} = 0 ] && PLATFORMS=(iOS macOS)
case $P in *.xcworkspace) SRC=(-workspace "$P");; *) SRC=(-project "$P");; esac
rm -rf "$OUT"; mkdir -p "$OUT"
cat > "$OUT/ExportOptions.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>method</key><string>app-store-connect</string>
<key>destination</key><string>upload</string>
<key>teamID</key><string>$TEAM</string>
<key>signingStyle</key><string>automatic</string>
<key>uploadSymbols</key><true/>
<key>manageAppVersionAndBuildNumber</key><false/>
</dict></plist>
PLIST
for PL in "${PLATFORMS[@]}"; do
  echo "=== archive $PL"
  xcodebuild archive "${SRC[@]}" -scheme "$SCHEME" -configuration Release -destination "generic/platform=$PL" \
    -archivePath "$OUT/$SCHEME-$PL.xcarchive" -allowProvisioningUpdates -quiet
  echo "=== upload $PL"
  xcodebuild -exportArchive -archivePath "$OUT/$SCHEME-$PL.xcarchive" -exportOptionsPlist "$OUT/ExportOptions.plist" \
    -exportPath "$OUT/export-$PL" -allowProvisioningUpdates > "$OUT/export-$PL.log" 2>&1 \
    || { tail -20 "$OUT/export-$PL.log"; echo "upload of $PL failed"; exit 1; }
  grep -E "Upload succeeded|EXPORT SUCCEEDED" "$OUT/export-$PL.log"
done
echo "=== all done"
