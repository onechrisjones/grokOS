# MCP / Bot Interface for Apps

Grok bots (or any MCP client) can drive the app manager via the CLI.

## Recommended calls

```sh
# Search the main library
appctl search krita

# Install
appctl install org.kde.krita

# List what is installed
appctl list

# Check optional layers
appctl android
appctl macos
```

## Output style

Plain text. Stable enough for a bot to parse or show the user.

## Future

A small MCP server wrapper around `appctl` can expose the same commands as tools. Not required for the first version — the shell CLI is enough.

Primary library is Flathub. Store layers stay optional and documented.
