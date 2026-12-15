#!/usr/bin/env bash
# Rebuilds dist/fast-ds-check.skill (SKILL.md at top level) and dist/fast-ds-check.zip (skill folder at top level).
set -euo pipefail
cd "$(dirname "$0")/.."
rm -f dist/fast-ds-check.skill dist/fast-ds-check.zip
(cd skills/fast-ds-check && zip -qr ../../dist/fast-ds-check.skill .)
(cd skills && zip -qr ../dist/fast-ds-check.zip fast-ds-check)
echo "Built dist/fast-ds-check.skill and dist/fast-ds-check.zip"
