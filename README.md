# Serpbit MCP server

Google search results and a cloud browser as tools for AI agents. The server is hosted: you connect to
`https://api.serpbit.com/mcp` (Streamable HTTP) and install nothing. This repository has the connection examples, the
registry manifest, a Gemini CLI extension and an agent skill. The server's code is not here.

- Docs: [serpbit.com/docs](https://serpbit.com/docs/?ref=github-serpbit-mcp#mcp)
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
| `google_resolve_links` | The real addresses of the links a `google_search` or `google_news` answer left on Google's redirect; free |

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

## Try it without an account

`https://api.serpbit.com/mcp/free` takes no key and no sign-in. In Claude Code:

```sh
claude mcp add --transport http serpbit-free https://api.serpbit.com/mcp/free
```

In Cursor, VS Code and other apps, use this URL in the examples below. It has `google_search`, one results page a call,
and `google_resolve_links`. One IP address has 10 searches a day, counted from 00:00 UTC; everyone together has 500. The
other tools need an account. [How the limits work](https://serpbit.com/docs/?ref=github-serpbit-mcp#mcp-free)

Claude and ChatGPT on the web share a few IP addresses among all their users, so the 10 searches run out sooner there.
Connect them as below and sign in.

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

Gemini CLI (adds the server and the skill below):

```sh
gemini extensions install https://github.com/serpbit/serpbit-mcp
# then /mcp auth serpbit in Gemini CLI to sign in
```

Kiro: [![Add to Kiro](https://kiro.dev/images/add-to-kiro.svg)](https://kiro.dev/launch/mcp/add?name=serpbit&config=%7B%22url%22%3A%22https%3A%2F%2Fapi.serpbit.com%2Fmcp%22%2C%22disabled%22%3Afalse%2C%22autoApprove%22%3A%5B%5D%7D)

Clients that only start local commands over stdio (Cline, Claude Desktop's config file, older clients) can reach it
through [mcp-remote](https://www.npmjs.com/package/mcp-remote) with a key from [app.serpbit.com/keys](https://app.serpbit.com/keys?ref=github-serpbit-mcp):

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

## Skill

[skills/serpbit/SKILL.md](skills/serpbit/SKILL.md) tells an agent which tool fits a task, how paging and link resolving
work, when to use the browser and what each call costs. To add it to an agent that reads Agent Skills:

```sh
npx skills add serpbit/serpbit-mcp
```

## Price

10,000 credits are $1. You buy them once, from $10, and they don't expire. The free plan has 3,000 credits a month with
no card.

- **Google tools** cost what the API call of the same name costs. A page of `google_search` is 3 credits, an AI
  Mode answer 2. A failed call is free.
- **The browser** spends the same credits by traffic: 10,000 a GB, after 1 GB free to try. A session is billed at least
  1 MB, and at least 10 MB for each hour it is open.

All prices: [serpbit.com/pricing](https://serpbit.com/pricing/?ref=github-serpbit-mcp)

## Support

support@serpbit.com, or an issue in this repository. Privacy policy: [serpbit.com/privacy](https://serpbit.com/privacy/?ref=github-serpbit-mcp)
