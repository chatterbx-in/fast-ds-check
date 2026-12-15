#!/usr/bin/env bash
# Rebuilds dist/fast-ds-check.skill from skills/fast-ds-check.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -f dist/fast-ds-check.skill
(cd skills/fast-ds-check && zip -qr ../../dist/fast-ds-check.skill .)
echo "Built dist/fast-ds-check.skill"
