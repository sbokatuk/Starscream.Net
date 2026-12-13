#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
version=${1:-4.0.8.1}
sdk9=$(mktemp -d)
trap 'rm -rf "$sdk9"' EXIT
printf '%s\n' '{"sdk":{"version":"9.0.100","rollForward":"latestFeature"}}' > "$sdk9/global.json"

# Use an iPhone from the newest runtime installed for the active Xcode.
device=${STARS_SIMULATOR_UDID:-$(xcrun simctl list devices available --json | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
for runtime in sorted((r for r in devices if ".iOS-" in r),
                      key=lambda r: tuple(map(int, r.split(".iOS-")[1].split("-"))), reverse=True):
    for device in devices[runtime]:
        if "iPhone" in device["name"]:
            print(device["udid"])
            sys.exit(0)
sys.exit("No available iPhone simulator")
')}
xcrun simctl boot "$device" 2>/dev/null || true
xcrun simctl bootstatus "$device" -b

for band in 7 8; do
    sdk_dir="$root"
    platform_version=16.1
    if [[ "$band" == 8 ]]; then
        sdk_dir="$sdk9"
        platform_version=18.0
    fi
    for platform in ios maccatalyst; do
        tfm="net$band.0-$platform$platform_version"
        rid=maccatalyst-arm64
        if [[ "$platform" == ios ]]; then rid=iossimulator-arm64; fi
        (cd "$sdk_dir" && dotnet build "$root/tests/Consumer/Consumer.csproj" \
            -p:ConsumerFramework="$tfm" -r "$rid" -p:PackageVersionUnderTest="$version")
        app="$root/tests/Consumer/bin/Debug/$tfm/$rid/Consumer.app"
        if [[ "$platform" == ios && "$band" == 7 ]]; then
            # The .NET 7 simulator build signs only its Mach-O executable. Seal the test bundle.
            codesign --force --sign - "$app"
        fi
        codesign --verify --deep --strict "$app"
        if [[ "$platform" == ios ]]; then
            xcrun simctl install "$device" "$app"
            xcrun simctl launch --console-pty "$device" com.sbokatuk.starscream.tests | tee "$sdk9/verdict"
        else
            "$app/Contents/MacOS/Consumer" 2>&1 | tee "$sdk9/verdict"
        fi
        grep -Fq 'Starscream consumer passed' "$sdk9/verdict"
    done
done
