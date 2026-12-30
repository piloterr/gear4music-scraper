<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gear4music-scraper"><img src="images/banner.png" alt="Gear4music Scraper API by Piloterr – scrape Gear4music data as JSON" width="100%"></a>
</p>

# Gear4music Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gear4music-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Gear4music Scraper API** lets you extract public data from Gear4music as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Gear4music Product API** — Get the title, price in pounds, stock status, description and main image of a Gear4music product from its URL, for price and stock monitoring.
- **Gear4music Search API** — Search Gear4music by keyword or listing URL and get products with price in pounds, stock message and link, for catalog and price monitoring.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Gear4music Product API](#gear4music-product-api) | `/v2/gear4music/product` | 100 | Get the title, price in pounds, stock status, description and main image of a Gear4music product from its URL, for price and stock monitoring. |
| [Gear4music Search API](#gear4music-search-api) | `/v2/gear4music/search` | 100 | Search Gear4music by keyword or listing URL and get products with price in pounds, stock message and link, for catalog and price monitoring. |

## Table of contents

- [How it works](#how-it-works)
- [Gear4music Product API](#gear4music-product-api)
- [Gear4music Search API](#gear4music-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gear4music-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Gear4music Product API

Get the title, price in pounds, stock status, description and main image of a Gear4music product from its URL, for price and stock monitoring.

`GET | POST https://api.piloterr.com/v2/gear4music/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a product page on gear4music.com, such as a url value returned by Gear4music Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/gear4music/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-Candy-Cola/6XJ8",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type Gear4MusicProduct = {
  id?: string;
  url?: string;
  image?: string;
  price?: number;
  title?: string;
  description?: string;
  availability?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-Candy-Cola/6XJ8",
});

const response = await fetch(`https://api.piloterr.com/v2/gear4music/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as Gear4MusicProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/gear4music/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-Candy-Cola/6XJ8"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "6XJ8",
  "url": "https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-Candy-Cola/6XJ8",
  "image": "https://r2.gear4music.com/media/117/1172523/1200/preview.jpg",
  "price": 499,
  "title": "Fender Standard Stratocaster, Candy Cola",
  "description": "Fender Standard Stratocaster, Candy Cola - The Fender Standard Stratocaster is a timeless electric guitar that blends classic style with …",
  "availability": "3 in stock",
  "price_display": "£ 499.00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Gear4music product code, the last part of the product URL. |
| `url` | string | Canonical URL of the product page. |
| `image` | string | URL of the main product image. |
| `price` | integer | Current price as a number, in pounds sterling. |
| `title` | string | Product name. |
| `description` | string | Description published in the page metadata. |
| `availability` | string | Stock message of the page, such as 3 in stock. |
| `price_display` | string | Price with its currency symbol, as shown on the page. |

## Gear4music Search API

Search Gear4music by keyword or listing URL and get products with price in pounds, stock message and link, for catalog and price monitoring.

`GET | POST https://api.piloterr.com/v2/gear4music/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or URL of a search or category page on gear4music.com, up to 500 characters. |
| `page` | number | — | Page number, starting at 1 (default). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/gear4music/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "fender stratocaster",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type Gear4MusicSearch = {
  results?: {
    id?: string;
    url?: string;
    price?: number;
    title?: string;
    description?: string;
    availability?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "fender stratocaster",
});

const response = await fetch(`https://api.piloterr.com/v2/gear4music/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as Gear4MusicSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/gear4music/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "fender stratocaster"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "6XJ8",
      "url": "https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-Candy-Cola/6XJ8",
      "price": 499,
      "title": "Fender Standard Stratocaster, Candy Cola",
      "description": "Iconic Fender Stratocaster style delivers timeless appeal with modern playability",
      "availability": "3 in stock",
      "price_display": "£499.00"
    },
    {
      "id": "6XJT",
      "url": "https://www.gear4music.com/Guitar-and-Bass/Fender-Standard-Stratocaster-HSS-Laurel-Fingerboard-Black-Pickguard-Black/6XJT",
      "price": 549,
      "title": "Fender Standard Stratocaster HSS Laurel Fingerboard, Black Pickguard, Black",
      "description": "HSS pickup set for increased versatility",
      "availability": "13 in stock",
      "price_display": "£549.00"
    }
  ],
  "pagination": {
    "next": "https://www.gear4music.com/Fender/Stratocaster.html?page=2",
    "page": 1,
    "per_page": 40,
    "total_pages": 5,
    "total_results": 177
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products of the page: id, title, url, price (pounds), price_display, availability and description. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].description` | string |  |
| `results[].availability` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the following page); the last three can be null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Gear4music plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=gear4music-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Gear4music?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/gear4music/product` **100**, `/v2/gear4music/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=gear4music-scraper) for plans.

### What data does the Gear4music API return?

Each endpoint returns structured JSON: **Gear4music Product** — `id`, `url`, `image`, `price`, `title`, `description`; **Gear4music Search** — `results[]`, `results[].id`, `results[].url`, `results[].price`, `results[].title`, `results[].description`.

### How do I paginate Gear4music results?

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=gear4music-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gear4music-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gear4music-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gear4music-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Gear4music is a trademark of its respective owner. This repository is not affiliated with or endorsed by Gear4music. Examples are released under the MIT license.</sub>
