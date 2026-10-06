#!/usr/bin/env bash
set -e

CDW="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CDW"

echo "Verifying project files..."
if [ ! -f "package/metadata.json" ]; then
    echo "Error: package/metadata.json not found!"
    exit 1
fi

LINTER=""
if command -v qmllint >/dev/null 2>&1; then
    LINTER="$(command -v qmllint)"
elif command -v qmllint6 >/dev/null 2>&1; then
    LINTER="$(command -v qmllint6)"
else
    for path in \
        "/usr/lib/qt6/bin/qmllint" \
        "/usr/bin/qmllint" \
        "/usr/bin/qmllint6" \
        /usr/lib/*-linux-gnu/qt6/bin/qmllint
    do
        if [ -x "$path" ]; then
            LINTER="$path"
            break
        fi
    done
fi

if [ -n "$LINTER" ]; then
    echo "Running qmllint with: $LINTER..."
    find package/contents/ui/ -name "*.qml" -exec "$LINTER" {} + || echo "qmllint warning (non-fatal)"
else
    echo "qmllint not found, skipping linting."
fi

echo "Running tests..."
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

if [ -n "$RUNNER" ]; then
    ./scripts/test.sh
else
    echo "qmltestrunner not found, skipping tests during packaging."
fi

if [ -z "$VERSION" ]; then
    VERSION=$(python3 -c "import json; print(json.load(open('package/metadata.json'))['KPlugin']['Version'])")
fi
export VERSION
echo "Packaging version: $VERSION"

mkdir -p dist
rm -f dist/*

(
    cd package
    python3 -c "
import json, os, zipfile

version = os.environ.get('VERSION', '1.0.0')
plasmoid_path = f'../dist/namaz-vakti-kde-{version}.plasmoid'

with zipfile.ZipFile(plasmoid_path, 'w', zipfile.ZIP_DEFLATED) as zipf:
    for root, dirs, files in os.walk('.'):
        for f in sorted(files):
            if f.startswith('.') or f.endswith('~') or f.endswith('.swp'):
                continue
            rel_path = os.path.relpath(os.path.join(root, f), '.')
            if rel_path == 'metadata.json':
                with open('metadata.json', 'r', encoding='utf-8') as mf:
                    data = json.load(mf)
                data['KPlugin']['Version'] = version
                zipf.writestr('metadata.json', json.dumps(data, indent=4) + '\n')
            else:
                zipf.write(os.path.join(root, f), rel_path)
"
)

cp "dist/namaz-vakti-kde-${VERSION}.plasmoid" "dist/namaz-vakti-kde-${VERSION}.zip"
if command -v rsvg-convert >/dev/null 2>&1; then
    rsvg-convert -w 512 -h 512 package/contents/icons/namaz-vakti.svg -o dist/logo.png
    cp dist/logo.png ./logo.png
fi

echo "Package created successfully at:"
echo "  dist/namaz-vakti-kde-${VERSION}.plasmoid"
echo "  dist/namaz-vakti-kde-${VERSION}.zip"
