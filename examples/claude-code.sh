# Sign in with OAuth: add the server, then run /mcp in Claude Code
claude mcp add --transport http serpbit https://api.serpbit.com/mcp

# Or with a key from https://app.serpbit.com/keys
claude mcp add --transport http serpbit https://api.serpbit.com/mcp \
  --header "Authorization: Bearer $SERPBIT_API_KEY"

# Only some tools
claude mcp add --transport http serpbit-search "https://api.serpbit.com/mcp?tools=google_search,google_news"
