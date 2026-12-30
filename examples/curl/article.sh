#!/usr/bin/env bash
# BFM Économie Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/bfmtv/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.bfmtv.com/economie/economie-social/le-prix-du-paracetamol-made-in-france-sera-revalorise-de-6-centimes-le-gouvernement-annonce-que-les-premieres-boites-de-medicaments-arriveront-des-juillet-dans-les-pharmacies_AD-202612280184.html
