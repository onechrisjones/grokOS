# Seamless Grok Bot on grokOS

If the user already has a Grok, X, or Cursor account that includes Grok Bot (X Subscription Premium/Super/Ultra, linked SuperGrok, certain Cursor plans, etc.), install and login is intentionally one-time and browser-based.

## Official path

1. Download the Linux build from https://x.ai/bot (`.deb` for Debian/Ubuntu, `.rpm` for Fedora, AppImage for anything else; x64 and aarch64).
2. Install it.
3. Launch Grok Bot.
4. Click **Sign in**. A browser opens.
5. Sign in with the existing account (Cursor / Grok / X). No separate Grok Bot login exists.
6. Done. The same bots, routines, and cloud computer appear on desktop and mobile.

Linux packages add a signed repository so future updates arrive via the normal package manager (or the AppImage self-updates).

## grokOS integration

The agent installer offers an option to pull and install the official Grok Bot package, then launch it so the browser sign-in can finish immediately.

Once signed in, Grok Bot can serve as the primary agent UI. The local `grokchat` TUI remains available for offline/local-model use and can coexist.

## Requirements reminder

- Plan that includes Grok Bot (or linked SuperGrok / X Premium+).
- Not on legacy Privacy Mode (the app will prompt to switch).
- Browser available for the one-time sign-in.

No extra accounts, no API keys required for the desktop app path.
