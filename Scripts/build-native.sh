#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
source_dir="$root/artifacts/upstream"
products="$root/artifacts/native"
revision=c6bfd1af48efcc9a9ad203665db12375ba6b145a
mkdir -p "$products"
if [[ ! -d "$source_dir/.git" ]]; then
    git clone --depth 1 --branch 4.0.8 https://github.com/daltoniam/Starscream.git "$source_dir"
fi
[[ "$(git -C "$source_dir" rev-parse HEAD)" == "$revision" ]]
git -C "$source_dir" diff --quiet HEAD
cd "$source_dir"

archive() {
    xcodebuild -project Starscream.xcodeproj -scheme Starscream -configuration Release \
        -destination "$2" -archivePath "$products/$1.xcarchive" \
        -derivedDataPath "$products/derived-$1" SKIP_INSTALL=NO \
        BUILD_LIBRARY_FOR_DISTRIBUTION=YES SUPPORTS_MACCATALYST=YES archive
}

archive ios 'generic/platform=iOS'
archive simulator 'generic/platform=iOS Simulator'
archive catalyst 'generic/platform=macOS,variant=Mac Catalyst'

# xcodebuild requires an unused output path. Keep the existing framework until assembly succeeds.
staging=$(mktemp -d "$products/framework.XXXXXX")
trap 'rm -rf "$staging"' EXIT
xcodebuild -create-xcframework \
    -framework "$products/ios.xcarchive/Products/Library/Frameworks/Starscream.framework" \
    -framework "$products/simulator.xcarchive/Products/Library/Frameworks/Starscream.framework" \
    -framework "$products/catalyst.xcarchive/Products/Library/Frameworks/Starscream.framework" \
    -output "$staging/Starscream.xcframework"
rm -rf "$products/Starscream.xcframework"
mv "$staging/Starscream.xcframework" "$products/"
cp LICENSE "$products/Starscream-LICENSE"
