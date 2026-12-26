#!/bin/sh

# Octolapse can launch this script from outside the checkout.
cd "$(dirname "$0")/.." || exit 1

# Keep lighting failures from interrupting the timelapse.
uv run --locked --offline src/main.py --on >/dev/null 2>&1
exit 0
