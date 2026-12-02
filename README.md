# Serpbit MCP server

Google search results and a cloud browser as tools for AI agents. The server is hosted: you connect to
`https://api.serpbit.com/mcp` (Streamable HTTP) and install nothing. This repository has the connection examples and
the registry manifest. The server's code is not here.

- Docs: https://serpbit.com/docs/#mcp
- Official MCP Registry: `com.serpbit/mcp`
- Glama: https://glama.ai/mcp/connectors/com.serpbit/mcp

## Tools

Google, as Markdown by default or JSON with `format: "json"`:

| Tool | What it returns |
|---|---|
| `google_search` | A Google results page: organic results, People also ask, top stories, the knowledge panel, the AI Overview with `ai_overview`, and with `content` the text of the top pages |
| `google_news` | Google News results |
| `google_shopping` | Google Shopping products with prices and stores |
| `google_shopping_product` | One product's offers from each store |
| `google_images` | Google Images results |
| `google_videos` | Google Videos results |
| `google_maps` | Places from Google Maps with address, rating and hours |
| `google_autocomplete` | Google's search suggestions |
| `google_ai_mode` | Google AI Mode's answer with its sources |

The browser: headful Chrome or Firefox on a residential connection in the country you pick.

| Tool | What it does |
|---|---|
| `browser_fetch` | Opens one URL and returns the page as Markdown, with a check saying whether the site's content or an anti-bot page came back |
| `browser_open` | Starts a session that stays open across calls, with a live view link a person can use to watch or take over |
| `browser_navigate` | Goes to a URL in the session |
| `browser_snapshot` | Reads the current page again with its numbered elements |
| `browser_click` | Clicks an element by its number |
| `browser_type` | Types into a field, and presses Enter with `submit` |
| `browser_screenshot` | Returns a PNG of the page |
| `browser_solve_captcha` | Solves a Turnstile or reCAPTCHA v2 widget on the page |
| `browser_close` | Ends the session and returns the traffic it used |

`?tools=google_search,google_news` on the URL offers only the tools you list.

## Connect

Most apps sign in with OAuth: add the URL as a custom connector and allow access on the Serpbit page that opens. There
is no key to copy.

Claude and ChatGPT: **Settings → Connectors → Add custom connector**, then the URL:

```
https://api.serpbit.com/mcp
```

Claude Code:

```sh
claude mcp add --transport http serpbit https://api.serpbit.com/mcp
# then /mcp in Claude Code to sign in

# or with a key
claude mcp add --transport http serpbit https://api.serpbit.com/mcp \
  --header "Authorization: Bearer $SERPBIT_API_KEY"
```

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "serpbit": { "url": "https://api.serpbit.com/mcp" }
  }
}
```

VS Code (`.vscode/mcp.json`):

```json
{
  "servers": {
    "serpbit": { "type": "http", "url": "https://api.serpbit.com/mcp" }
  }
}
```

Clients that only start local commands over stdio (Cline, Claude Desktop's config file, older clients) can reach it
through [mcp-remote](https://www.npmjs.com/package/mcp-remote) with a key from https://app.serpbit.com/keys:

```json
{
  "mcpServers": {
    "serpbit": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://api.serpbit.com/mcp", "--header", "Authorization:${AUTH_HEADER}"],
      "env": { "AUTH_HEADER": "Bearer sb_live_..." }
    }
  }
}
```

More in [examples/](examples/).

## Price

Google tools cost what the API call of the same name costs. The free plan has 1,000 credits a month with no card; a
results page is 1 credit, and a failed call is free. The browser is paid by traffic, from $2.19 a GB, with 1 GB free to
try. Plans: https://serpbit.com/pricing/

## Support

support@serpbit.com, or an issue in this repository.
