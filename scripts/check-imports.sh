#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

FAILURES=0

forbid() {
    local folder="$1"
    local modules="$2"
    local reason="$3"
    if [ ! -d "$folder" ]; then
        return
    fi
    local found
    found=$(grep -rnE "^(@testable )?import ($modules)\$" "$folder" --include='*.swift' || true)
    if [ -n "$found" ]; then
        printf '%s\n%s\n\n' "$reason" "$found"
        FAILURES=1
    fi
}

APP_MODULES="Domain|Data|[A-Za-z]+Feature"

forbid AppFoundation/Sources "$APP_MODULES" "AppFoundation never imports AppModules."
forbid AppFoundation/Sources/DesignSystem "Domain" "DesignSystem never imports Domain."
forbid AppFoundation/Sources/Core "Networking|Storage|DesignSystem|FeatureKit|TestSupport|SwiftUI|SwiftData" "Core imports nothing above it."
forbid AppModules/Sources/Domain "SwiftUI|SwiftData|Networking|Storage|DesignSystem|FeatureKit|Data|[A-Za-z]+Feature" "Domain has no SwiftUI, SwiftData or networking."
forbid ExamplePreview "Data|Storage|Networking" "A preview app builds without Data, Storage or Networking."

for folder in AppFoundation/Sources/* AppModules/Sources/* PlantsAndPawsApp ExamplePreview; do
    case "$folder" in
        AppFoundation/Sources/Storage) ;;
        *) forbid "$folder" "SwiftData" "Only Storage imports SwiftData." ;;
    esac
done

for feature in AppModules/Sources/*Feature; do
    forbid "$feature" "Data|Storage|Networking|TestSupport|SwiftData|[A-Za-z]+Feature" \
        "Features import Domain, FeatureKit, DesignSystem and Core only."
done

if [ "$FAILURES" -ne 0 ]; then
    printf 'Import rules are broken.\n'
    exit 1
fi
