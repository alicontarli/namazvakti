#!/usr/bin/env bash
set -e

CDW="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CDW"

export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-offscreen}"

RUNNER=""
if command -v qmltestrunner >/dev/null 2>&1; then
    RUNNER="$(command -v qmltestrunner)"
elif command -v qml6testrunner >/dev/null 2>&1; then
    RUNNER="$(command -v qml6testrunner)"
else
    for path in \
        "/usr/lib/qt6/bin/qmltestrunner" \
        "/usr/bin/qmltestrunner" \
        "/usr/bin/qml6testrunner" \
        /usr/lib/*-linux-gnu/qt6/bin/qmltestrunner
    do
        if [ -x "$path" ]; then
            RUNNER="$path"
            break
        fi
    done
fi

if [ -z "$RUNNER" ]; then
    echo "Error: qmltestrunner not found!"
    exit 1
fi

echo "Running QML tests with: $RUNNER"
"$RUNNER" -input tests/tst_namazvakti.qml
