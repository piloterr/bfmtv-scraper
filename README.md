<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bfmtv-scraper"><img src="images/banner.png" alt="BFM Économie Scraper API by Piloterr – scrape BFM Économie data as JSON" width="100%"></a>
</p>

# BFM Économie Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bfmtv-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr BFM Économie Scraper API** lets you extract public data from BFM Économie as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **BFM Économie Article API** — Read a French business news story from BFM Économie by URL: title, summary, author, dates, image and text, to monitor the French economy.
- **BFM Économie Search API** — List French business news titles and URLs from BFM Économie (bfmtv.com), by page or filtered on a word, to follow the French economy.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [BFM Économie Article API](#bfm-économie-article-api) | `/v2/bfmtv/article` | 100 | Read a French business news story from BFM Économie by URL |
| [BFM Économie Search API](#bfm-économie-search-api) | `/v2/bfmtv/search` | 100 | List French business news titles and URLs from BFM Économie (bfmtv.com), by page or filtered on a word, to follow the French economy. |

## Table of contents

- [How it works](#how-it-works)
- [BFM Économie Article API](#bfm-économie-article-api)
- [BFM Économie Search API](#bfm-économie-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bfmtv-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## BFM Économie Article API

Read a French business news story from BFM Économie by URL: title, summary, author, dates, image and text, to monitor the French economy.

`GET | POST https://api.piloterr.com/v2/bfmtv/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a story on bfmtv.com, or its path starting with a slash, such as a url value returned by BFM Économie Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bfmtv/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.bfmtv.com/economie/economie-social/le-prix-du-paracetamol-made-in-france-sera-revalorise-de-6-centimes-le-gouvernement-annonce-que-les-premieres-boites-de-medicaments-arriveront-des-juillet-dans-les-pharmacies_AD-202612280184.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BfmconomieArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  image_url?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.bfmtv.com/economie/economie-social/le-prix-du-paracetamol-made-in-france-sera-revalorise-de-6-centimes-le-gouvernement-annonce-que-les-premieres-boites-de-medicaments-arriveront-des-juillet-dans-les-pharmacies_AD-202612280184.html",
});

const response = await fetch(`https://api.piloterr.com/v2/bfmtv/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BfmconomieArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bfmtv/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.bfmtv.com/economie/economie-social/le-prix-du-paracetamol-made-in-france-sera-revalorise-de-6-centimes-le-gouvernement-annonce-que-les-premieres-boites-de-medicaments-arriveront-des-juillet-dans-les-pharmacies_AD-202612280184.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.bfmtv.com/economie/economie-social/le-prix-du-paracetamol-made-in-france-sera-revalorise-de-6-centimes-le-gouvernement-annonc…",
  "title": "Le prix du paracétamol \"Made in France\" sera revalorisé de 6 centimes: le gouvernement annonce que les...",
  "authors": [
    "example"
  ],
  "image_url": "https://io-fsly-bfmtv.cdn.nextradiotv.com/8VSRzUgKUHoE6a_eW9F_ylJKe9s=/0x6:1232x699/1232x0/images/-316127.jpg",
  "paragraphs": [
    "En contrepartie, \"une baisse de 5 centimes\" d'euros sera appliquée aux industriels qui n'utilisent pas le principe actif fabriqué en Fran…"
  ],
  "updated_at": "2026-12-28T09:49:32+01:00",
  "description": "Un accord a été finalisé vendredi dernier entre l'État, le chimiste Seqens et les laboratoires Opella et Upsa, qui \"s'engagent à acheter …",
  "published_at": "2026-12-28T09:49:32+01:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the story that was read. |
| `title` | string | Headline in French, cut short with three dots when the page shortens it. |
| `authors` | string[] | Author names or initials as signed on the page. |
| `image_url` | string | Address of the lead image. |
| `paragraphs` | string[] | Body text in reading order, one string per paragraph. |
| `updated_at` | string | Date and time of the last modification, ISO 8601 with time zone. |
| `description` | string | Summary of the story, which can also be cut short. |
| `published_at` | string | Publication date and time, ISO 8601 with time zone. |

## BFM Économie Search API

List French business news titles and URLs from BFM Économie (bfmtv.com), by page or filtered on a word, to follow the French economy.

`GET | POST https://api.piloterr.com/v2/bfmtv/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | A word that filters titles on the BFM Économie front page, or the URL of a page on bfmtv.com. Empty reads the front page. |
| `page` | number | — | Page of 20 results, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bfmtv/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "France",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BfmconomieSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "France",
});

const response = await fetch(`https://api.piloterr.com/v2/bfmtv/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BfmconomieSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bfmtv/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "France"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.bfmtv.com/economie/entreprises/cette-pme-nordiste-debite-3-5-millions-de-truffes-au-chocolat-par-jour-et-exporte-dans-le-mond…",
      "title": "Cette PME nordiste débite 3,5 millions de truffes au chocolat par jour et exporte dans le monde entier: on a visité l'usine du \"leader mo…",
      "image_url": "https://io-fsly-bfmtv.cdn.nextradiotv.com/l9Fj8uAd4_ymwGdeDFOUPDYdiIo=/0x192:2048x1344/120x0/images/Chocmod-2397978.jpg"
    },
    {
      "url": "https://www.bfmtv.com/economie/international/un-milei-2-0-en-amerique-latine-le-president-colombien-veut-reduire-de-40-le-cout-de-la-bure…",
      "title": "Un Milei 2.0 en Amérique latine? Le président colombien veut réduire de 40% le coût de la bureaucratie et la transformer grâce à l'IA",
      "image_url": "https://io-fsly-bfmtv.cdn.nextradiotv.com/3-wM4D2mLR9ljk52s89M6Vmhh88=/0x106:2048x1258/400x0/images/Abelardo-de-la-Espriella-est-devenu-c…"
    }
  ],
  "pagination": {
    "next": null,
    "page": 2,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 40
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Entries found, each with a title and a url, plus image_url when the page shows an image. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (number of results returned), total_results, total_pages and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — BFM Économie plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bfmtv-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape BFM Économie?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/bfmtv/article` **100**, `/v2/bfmtv/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=bfmtv-scraper) for plans.

### What data does the BFM Économie API return?

Each endpoint returns structured JSON: **BFM Économie Article** — `url`, `title`, `authors`, `image_url`, `paragraphs`, `updated_at`; **BFM Économie Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate BFM Économie results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bfmtv-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bfmtv-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bfmtv-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bfmtv-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>BFM Économie is a trademark of its respective owner. This repository is not affiliated with or endorsed by BFM Économie. Examples are released under the MIT license.</sub>
