# Installing the Serpbit MCP server

The server is hosted at `https://api.serpbit.com/mcp` (Streamable HTTP). Nothing needs to be built or run locally.

To try Google Search with no account, add `https://api.serpbit.com/mcp/free` with no header and stop there. It has
`google_search` and `google_resolve_links`, 10 searches a day from one IP address. For every tool:

1. Ask the user for a Serpbit API key. They make one at https://app.serpbit.com/keys; the free plan has 3,000 credits a month and needs no card.
2. If the client supports remote HTTP servers, add `https://api.serpbit.com/mcp` with the header `Authorization: Bearer <key>`.
3. If the client only starts local stdio servers, use mcp-remote:

```json
{
  "mcpServers": {
    "serpbit": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://api.serpbit.com/mcp", "--header", "Authorization:${AUTH_HEADER}"],
      "env": { "AUTH_HEADER": "Bearer <key>" }
    }
  }
}
```

4. Check it with the `google_autocomplete` tool and `q: "serpbit"`: it costs one credit and returns a list of suggestions.
