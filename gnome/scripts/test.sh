#!/usr/bin/env bash
set -e

CDW="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$CDW"

if command -v gjs >/dev/null 2>&1; then
    echo "Running tests with GJS..."
    gjs -m tests/schedule.test.js
elif command -v node >/dev/null 2>&1; then
    echo "Running tests with Node.js..."
    node --loader ./tests/loader.mjs tests/schedule.test.js
else
    echo "Error: Neither gjs nor node found!"
    exit 1
fi
