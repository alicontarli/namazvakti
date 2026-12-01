#!/usr/bin/env bash
set -e

CDW="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CDW"

echo "Verifying project files..."
if [ ! -f "package/metadata.json" ]; then
    echo "Error: package/metadata.json not found!"
    exit 1
fi

find_qt6_tool() {
    local tool="$1"
    shift

    for path in \
        "/usr/lib/qt6/bin/$tool" \
        "/usr/lib64/qt6/bin/$tool" \
        /usr/lib/*-linux-gnu/qt6/bin/"$tool"
    do
        if [ -x "$path" ]; then
            echo "$path"
            return 0
        fi
    done

    for cmd in "$@" "$tool"; do
        if command -v "$cmd" >/dev/null 2>&1; then
            command -v "$cmd"
            return 0
        fi
    done

    return 1
}

LINTER="$(find_qt6_tool qmllint qmllint6 qmllint-qt6 || true)"

if [ -n "$LINTER" ]; then
    echo "Running qmllint with: $LINTER..."
    find package/contents/ui/ -name "*.qml" -exec "$LINTER" {} + || echo "qmllint warning (non-fatal)"
else
    echo "qmllint not found, skipping linting."
fi

echo "Running tests..."
if find_qt6_tool qmltestrunner qml6testrunner qmltestrunner6 qmltestrunner-qt6 >/dev/null; then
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
