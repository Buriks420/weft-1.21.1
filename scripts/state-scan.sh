#!/usr/bin/env bash
# state-scan.sh <server.jar> [state.tsv]: which fields can several threads change, and what has been decided about each?
# Exit code 1 if there is a field without a rule in scripts/state-scan/rules.tsv.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)/state-scan"
java_bin="${JAVA_HOME:+$JAVA_HOME/bin/}java"
if [ ! -x "$java_bin" ]; then
    java_bin="$(command -v java)"
fi
cache="${GRADLE_USER_HOME:-$HOME/.gradle}/caches/modules-2/files-2.1/org.ow2.asm"
cp="$(find "$cache" -name 'asm-9*.jar' ! -name '*-sources.jar' | sort | tail -1):$(find "$cache" -name 'asm-tree-9*.jar' ! -name '*-sources.jar' | sort | tail -1):$(find "$cache" -name 'asm-analysis-9*.jar' ! -name '*-sources.jar' | sort | tail -1)"
exec "$java_bin" -cp "$cp" "$here/StateScan.java" "$1" "$here/rules.tsv" "${2:-/dev/null}"
