#!/usr/bin/env bash
# Gear4music Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/gear4music/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-Candy-Cola/6XJ8
