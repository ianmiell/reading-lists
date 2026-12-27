#!/usr/bin/env bash
# Publish the hub and every reading list it links to. Run with sudo.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
for r in critical-theory-reading-list james-joyce-reading-list psychoanalysis-reading-list modernism-reading-list; do
    "$here/../../$r/deploy/install.sh"
done
"$here/install.sh"
