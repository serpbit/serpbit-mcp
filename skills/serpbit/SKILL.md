---
name: serpbit
description: Search Google and read hard-to-reach web pages with the Serpbit MCP tools. Use it when a task needs live Google results (web, news, shopping, images, videos, maps, autocomplete), Google AI Mode's answer with its sources, the real addresses behind Google's redirect links, or a page that blocks plain requests and needs a real browser. Says which tool fits, how paging works and what each call costs in credits.
license: MIT
metadata:
  homepage: https://serpbit.com/docs/#mcp
---

# Serpbit

The tools come from Serpbit's hosted MCP server, `https://api.serpbit.com/mcp` (Streamable HTTP). It signs in with
OAuth, or takes a key from https://app.serpbit.com/keys as `Authorization: Bearer <key>`. If none of the tools below are
available, ask the user to add the server: https://github.com/serpbit/serpbit-mcp has the command for each client.

Tool names here are the server's own. A client may show them with a prefix, such as `mcp__serpbit__google_search`.

## Pick the tool

| The user wants | Tool | Cost |
|---|---|---|
| Web results for a question or a keyword | `google_search` | 3 credits a page, 1 with `light: true` |
| News or recent events | `google_news` | 2 credits a page |
| Google's written answer with the sites it cites | `google_ai_mode` | 2 credits an answer |
| Products with prices and stores | `google_shopping` | 5 credits a page |
| Every store's offer for one product | `google_shopping_product` | 2 credits |
| Pictures | `google_images` | 4 credits a page |
| Videos from any platform | `google_videos` | 2 credits a page |
| Places of a kind in an area | `google_maps` | 2 credits a page |
| What people type around a phrase | `google_autocomplete` | 1 credit |
| The real address behind a Google redirect link | `google_resolve_links` | free |
| One page that blocks plain requests or needs JavaScript | `browser_fetch` | traffic, 10 credits a MB |
| Several steps on a site: click, type, sign in | `browser_open` and the other `browser_*` tools | traffic, 10 credits a MB |

A Google call that fails costs nothing. The free plan has 3,000 credits a month.

## Searching

- Start with one page of `google_search`. It already carries the AI Overview when Google shows one, People also ask,
  top stories and the knowledge panel. Ask for more only when the answer isn't there.
- `light: true` returns the organic results alone for 1 credit a page instead of 3. Use it when links and snippets are
  enough. It can't be combined with `ai_overview: true` or a phone's `device`.
- `content: N` also returns the main text of the first N result pages, 1 credit per page read. Use it when the snippets
  are too short to answer; it saves fetching those pages one by one.
- `pages: N` returns pages 1 to N in one call. `start: 10` returns page 2 alone, `start: 20` page 3. The two don't
  combine. Each page costs its credits, so go past page 1 only when the task needs it.
- `gl` sets the country (default `us`), `hl` the interface language, and `location` a city or ZIP code in Google's form,
  such as `Austin,Texas,United States`. Results differ by country, so set `gl` when the user names one.
- `tbs: "qdr:d"` keeps the past day; `qdr:w`, `qdr:m` and `qdr:y` keep the past week, month and year.
- Answers come as Markdown. Use `format: "json"` when you need every field, for example to process results in code.

## Search, AI Mode or Shopping

- `google_search` answers with facts, sources and links. It is faster than AI Mode, and with
  `light: true` it costs half as much.
- `google_ai_mode` gives a written answer that pulls several sources together, and shows which sites Google's AI cites
  for a question. It takes 5 to 60 seconds and costs 2 credits. Set `location` for questions about things nearby.
- `google_shopping` finds products and compares prices across stores. Pass a product's `product_id` to
  `google_shopping_product` for every store's price, delivery and total. To apply one of the answer's `filters`, call
  `google_shopping` again with that option's `q` and `shoprs` together.
- `google_maps` lists places with address, rating, hours and phone, 20 a page. Put the kind of place in `q` and the area
  in `location`.

## Google's redirect links

Some links in a `google_search` or `google_news` answer still point at Google's redirect. The answer lists them in
`links_pending` and ends with a `request_id`. Call `google_resolve_links` with that `request_id` and `wait: true` to get
the real addresses. Google lets them through a few at a time, so most come back in 20 to 70 seconds. If the status is
`pending`, call again after `retry_after` seconds. The call is free and the `request_id` works for 24 hours. Resolve
links when the user needs the addresses, to open, cite or store them.

## Browser

The `browser_*` tools open pages in a real Chrome or Firefox on a residential connection in the country set by
`country` (default `us`). Use them when a plain request returns an error, an empty page or an anti-bot page, or when the
page needs JavaScript. Pages that a search found can often be read in the same call with `google_search` and
`content`.

- `browser_fetch` reads one page and returns Markdown with a page check that says whether the site's content or an
  anti-bot challenge came back. Nothing carries over to the next call. `wait: "networkidle"` helps on pages that keep
  loading content. `engine: "auto"`, the default, picks the browser that passes the site.
- For several steps, `browser_open` starts a session and returns a `session_id` and a live view link. Then use
  `browser_navigate`, `browser_click` and `browser_type` with element numbers from the last page, `browser_snapshot` to
  read the page again and `browser_screenshot` for a picture. Call `browser_close` when done; an unused session ends
  after 10 minutes.
- Chrome sessions solve Turnstile and reCAPTCHA v2 widgets by themselves. Call `browser_solve_captcha` only
  if the page check still reports one. For other challenges, or when the site needs the user's own login, give the user
  the live view link so they can take over.
- The browser is billed by the traffic it moves, about 1 to 3 MB a page: 10 credits a MB, after the account's free
  traffic. A session is billed at least 1 MB, and at least 10 MB for each hour it is open, so close it when done.
