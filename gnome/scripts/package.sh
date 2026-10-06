#!/usr/bin/env bash
set -e

CDW="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CDW"

echo "Compiling translations..."
./compile_translations.sh

# Determine version
if [ -z "$VERSION" ]; then
    if [ -f "package.json" ]; then
        VERSION=$(python3 -c "import json; print(json.load(open('package.json')).get('version', '1.0.0'))" 2>/dev/null || echo "1.0.0")
    else
        VERSION="1.0.0"
    fi
fi
export VERSION
echo "Packaging GNOME extension version: $VERSION"

mkdir -p dist
rm -f dist/*

python3 -c "
import os, zipfile

version = os.environ.get('VERSION', '1.0.0')
zip_filename = f'dist/namaz-vakti-gnome-{version}.zip'

files_to_zip = [
    'extension.js',
    'prefs.js',
    'metadata.json',
    'stylesheet.css',
    'schemas/org.gnome.shell.extensions.namaz-vakti-gnome.gschema.xml'
]

with zipfile.ZipFile(zip_filename, 'w', zipfile.ZIP_DEFLATED) as zipf:
    for f in files_to_zip:
        if os.path.exists(f):
            zipf.write(f, f)
        else:
            raise FileNotFoundError(f'Missing required file: {f}')
    for root, dirs, files in sorted(os.walk('src')):
        for file in sorted(files):
            if file.startswith('.') or file.endswith('~') or file.endswith('.swp'):
                continue
            p = os.path.join(root, file)
            zipf.write(p, p)
    for root, dirs, files in sorted(os.walk('locale')):
        for file in sorted(files):
            if file.endswith('.mo'):
                p = os.path.join(root, file)
                zipf.write(p, p)
"

# Also provide unversioned copy for convenience
cp "dist/namaz-vakti-gnome-${VERSION}.zip" "dist/namaz-vakti-gnome.zip"

echo "Package created successfully at:"
echo "  dist/namaz-vakti-gnome-${VERSION}.zip"
echo "  dist/namaz-vakti-gnome.zip"
