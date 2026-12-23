#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

DESTINATION="${DESTINATION:-platform=iOS Simulator,name=iPhone 18 Pro}"
DERIVED_DATA="${DERIVED_DATA:-build/DerivedData}"
PROJECT="PlantsAndPawsApp.xcodeproj"
SOURCES=(AppFoundation/Sources AppFoundation/Tests AppModules/Sources AppModules/Tests PlantsAndPawsApp PlantsAndPawsAppTests PlantsAndPawsAppUITests ExamplePreview)
export SWIFT_TESTING_XCTEST_INTEROP_MODE=complete
export STRICT_WARNINGS=1

step() {
    printf '\n==> %s\n' "$1"
}

run_xcodebuild() {
    xcodebuild "$@" \
        -destination "$DESTINATION" \
        -derivedDataPath "$DERIVED_DATA" \
        -quiet
}

run_project() {
    run_xcodebuild "$@" -project "$PROJECT" SWIFT_TREAT_WARNINGS_AS_ERRORS=YES GCC_TREAT_WARNINGS_AS_ERRORS=YES
}

step "Format check"
EXISTING=()
for path in "${SOURCES[@]}"; do
    if [ -d "$path" ]; then
        EXISTING+=("$path")
    fi
done
xcrun swift-format lint --strict --recursive --parallel "${EXISTING[@]}"

step "Style rules"
scripts/check-style.sh

step "Import rules"
scripts/check-imports.sh

step "AppFoundation tests"
(cd AppFoundation && DERIVED_DATA="../$DERIVED_DATA" run_xcodebuild test -scheme AppFoundation-Package)

step "AppModules tests"
(cd AppModules && DERIVED_DATA="../$DERIVED_DATA" run_xcodebuild test -scheme AppModules-Package)

step "App build, Dev"
run_project build -scheme PlantsAndPawsApp -configuration Debug

step "App build, Prod"
run_project build -scheme PlantsAndPawsApp -configuration Release

step "Preview app build"
run_project build -scheme ExamplePreview -configuration Debug

step "App tests"
run_project test -scheme PlantsAndPawsApp

printf '\nAll checks passed.\n'
