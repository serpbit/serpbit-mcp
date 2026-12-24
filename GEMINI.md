# Serpbit

This extension adds Serpbit's hosted MCP server (`https://api.serpbit.com/mcp`): Google results as tools, and a real
browser for pages that block plain requests or need JavaScript.

The first time, sign in with `/mcp auth serpbit`. A Serpbit page opens in the browser; allow access there. The free plan
has 3,000 credits a month and needs no card.

Which tool to call:

- `google_search` for web results, 3 credits a page, or 1 with `light: true` when the organic results alone are enough.
  `content: 3` adds the text of the top three pages, 1 credit each.
- `google_ai_mode` for Google's written answer with the sites it cites, 2 credits.
- `google_news`, `google_shopping`, `google_shopping_product`, `google_images`, `google_videos`, `google_maps` and
  `google_autocomplete` when the user wants one kind of result.
- `google_resolve_links` with an answer's `request_id` returns the real addresses of the links listed in its
  `links_pending`. It is free.
- `browser_fetch` reads one page that blocks plain requests. `browser_open` and the other `browser_*` tools work through
  a site in several steps. The browser is billed by traffic, about 1 to 3 MB a page and 10 credits a MB.

A failed Google call costs nothing. The `serpbit` skill in this extension has more on picking a tool, paging and the
browser.
