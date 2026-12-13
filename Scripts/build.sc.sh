#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
version=4.0.8
ios_version=4.0.8
mac_version=4.0.8
revision=1
for arg in "$@"; do
    case "$arg" in
        VERSION=*) version=${arg#*=} ;;
        IOSVERSION=*) ios_version=${arg#*=} ;;
        MACVERSION=*) mac_version=${arg#*=} ;;
        BUILD=*) revision=${arg#*=} ;;
        ANDROIDVERSION=*) ;; # Historical argument for the shared script template.
        *) echo "Unknown argument: $arg" >&2; exit 2 ;;
    esac
done
if [[ "$version" != 4.0.8 || "$ios_version" != 4.0.8 || "$mac_version" != 4.0.8 ]]; then
    echo "The pinned Starscream source builds 4.0.8." >&2
    exit 2
fi
if [[ ! "$revision" =~ ^[0-9]+(-[A-Za-z0-9.-]+)?$ ]]; then
    echo "Invalid NuGet binding revision: $revision" >&2
    exit 2
fi

./Scripts/build-native.sh
package_version="$version.$revision"
for platform in iOS Mac; do
    dotnet pack "Bindings/Starscream.Net.$platform/Starscream.Net.$platform.csproj" \
        --configuration Release --output NugetPackages -p:PackageVersion="$package_version"
done
dotnet pack NugetPackages/Starscream.Net.csproj --configuration Release \
    --output NugetPackages -p:PackageVersion="$package_version"
