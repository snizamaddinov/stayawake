#!/bin/zsh
set -euo pipefail

project_directory="${0:A:h}"
application_bundle="${1:-${project_directory}/build}/StayAwake.app"

/bin/mkdir -p "${application_bundle}/Contents/MacOS"
/bin/cp "${project_directory}/Info.plist" "${application_bundle}/Contents/Info.plist"
/usr/bin/xcrun swiftc "${project_directory}/main.swift" -O -target "$(/usr/bin/uname -m)-apple-macosx13.0" -o "${application_bundle}/Contents/MacOS/StayAwake"
/usr/bin/codesign --force --sign - "${application_bundle}"
