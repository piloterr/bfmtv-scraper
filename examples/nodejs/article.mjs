// BFM Économie Article API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node article.mjs

const params = new URLSearchParams({
  "query": "https://www.bfmtv.com/economie/economie-social/le-prix-du-paracetamol-made-in-france-sera-revalorise-de-6-centimes-le-gouvernement-annonce-que-les-premieres-boites-de-medicaments-arriveront-des-juillet-dans-les-pharmacies_AD-202612280184.html",
});

const response = await fetch(`https://api.piloterr.com/v2/bfmtv/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
