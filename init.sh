#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pwd
xcodebuild build -project Appamada.xcodeproj -scheme Appamada -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO
printf "%s\n" "Start with open Appamada.xcodeproj"
if [[ "${RUN_START_COMMAND:-0}" == 1 ]]; then
  open Appamada.xcodeproj
fi
