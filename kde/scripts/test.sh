#!/usr/bin/env bash
set -e

CDW="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CDW"

export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-offscreen}"

find_qt6_runner() {
    for path in \
        "/usr/lib/qt6/bin/qmltestrunner" \
        "/usr/lib64/qt6/bin/qmltestrunner" \
        /usr/lib/*-linux-gnu/qt6/bin/qmltestrunner
    do
        if [ -x "$path" ]; then
            echo "$path"
            return 0
        fi
    done

    for cmd in qml6testrunner qmltestrunner6 qmltestrunner-qt6 qmltestrunner; do
        if command -v "$cmd" >/dev/null 2>&1; then
            command -v "$cmd"
            return 0
        fi
    done

    return 1
}

RUNNER="$(find_qt6_runner || true)"

if [ -z "$RUNNER" ]; then
    echo "Error: qmltestrunner not found!"
    exit 1
fi

echo "Running QML tests with: $RUNNER"
"$RUNNER" -input tests/tst_namazvakti.qml
